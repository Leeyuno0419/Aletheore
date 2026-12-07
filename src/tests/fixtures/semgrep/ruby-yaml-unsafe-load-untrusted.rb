# Fixture for ruby-yaml-unsafe-load-untrusted and ruby-yaml-load-untrusted.
# The line under a ruleid comment must be reported by the rule it names; the
# line under an ok comment must stay silent for that rule. (Writing either
# marker with its colon here makes `semgrep --test` read this as one.)

def unsafe_load_from_params
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(params[:config])
end

def psych_unsafe_load_from_request
  # ruleid: ruby-yaml-unsafe-load-untrusted
  Psych.unsafe_load(request.body.read)
end

def unsafe_load_from_cookies
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(cookies[:prefs])
end

def unsafe_load_from_a_file_at_a_request_path
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(File.read(params[:path]))
end

def unsafe_load_through_the_top_level_constant
  # ruleid: ruby-yaml-unsafe-load-untrusted
  ::YAML.unsafe_load(params[:qualified])
end

def unsafe_load_with_keyword_arguments
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(params[:config], filename: "upload.yml")
end

def unsafe_load_from_stdin
  # ruleid: ruby-yaml-unsafe-load-untrusted
  Psych.unsafe_load($stdin.read)
end

def unsafe_load_from_the_environment
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(ENV['CONFIG'])
end

def plain_load_from_params
  # ruleid: ruby-yaml-load-untrusted
  YAML.load(params[:config])
end

def plain_psych_load_from_a_file_at_an_env_path
  # ruleid: ruby-yaml-load-untrusted
  Psych.load(File.read(ENV["IMPORT_PATH"]))
end

def plain_load_from_request
  # ruleid: ruby-yaml-load-untrusted
  ::YAML.load(request.raw_post)
end

def safe_load_from_params
  # ok: ruby-yaml-unsafe-load-untrusted
  # ok: ruby-yaml-load-untrusted
  YAML.safe_load(params[:config])
end

def safe_load_with_permitted_classes
  # ok: ruby-yaml-unsafe-load-untrusted
  # ok: ruby-yaml-load-untrusted
  YAML.safe_load(File.read("/tmp/import.yml"), permitted_classes: [Date])
end

def unsafe_load_a_literal
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load("--- :ok\n")
end

def plain_load_a_literal
  # ok: ruby-yaml-load-untrusted
  YAML.load("--- :ok\n")
end

def unsafe_load_our_own_dump
  settings = { theme: "dark" }
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(YAML.dump(settings))
end

def unsafe_load_a_constant
  DEFAULTS = YAML.dump({ ok: true })
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(DEFAULTS)
end

def unsafe_load_from_request_params
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(request.params[:config])
end

def unsafe_load_from_request_get
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(request.GET["config"])
end

def plain_load_from_request_post
  # ruleid: ruby-yaml-load-untrusted
  YAML.load(request.POST["config"])
end

def unsafe_load_file_from_params
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load_file(params[:p])
end

def psych_unsafe_load_file_from_argv
  # ruleid: ruby-yaml-unsafe-load-untrusted
  ::Psych.unsafe_load_file(ARGV[0])
end

def unsafe_load_from_an_interpolated_path
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(File.read("uploads/#{params[:name]}.yml"))
end

def unsafe_load_a_bundled_config
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(File.read("config.yml"))
end

def unsafe_load_a_bundled_config_opened
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(File.open("config/settings.yml").read)
end

def plain_load_a_bundled_config
  # ok: ruby-yaml-load-untrusted
  YAML.load(IO.read("config.yml"))
end

def unsafe_load_file_a_literal_path
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load_file("config.yml")
end

def unsafe_load_from_some_other_reader
  # Not a source in the list: only the request, files, STDIN, ENV and ARGV are.
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(template.read)
end

# Through local variables, calls and interpolation inside one method. The first
# is the example from #1479.
def unsafe_load_through_a_local
  data = params[:x]
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(data)
end

def psych_unsafe_load_of_a_file_through_a_local
  raw = File.read(path)
  # ruleid: ruby-yaml-unsafe-load-untrusted
  Psych.unsafe_load(raw)
end

def unsafe_load_through_two_locals_and_a_call
  body = request.body.read
  document = body.strip
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(document)
end

def unsafe_load_through_strong_parameters
  data = params.require(:import).permit(:yaml)[:yaml]
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(data)
end

def unsafe_load_through_a_decoder
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(Base64.decode64(cookies[:prefs]))
end

def unsafe_load_of_an_interpolated_document
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load("name: #{params[:name]}")
end

def unsafe_load_when_one_branch_is_the_request
  data = if params[:inline] then params[:config] else File.read("default.yml") end
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(data)
end

def unsafe_load_inside_a_block
  data = params[:x]
  items.each do |item|
    # ruleid: ruby-yaml-unsafe-load-untrusted
    YAML.unsafe_load(data)
  end
end

def unsafe_load_file_at_a_path_built_from_the_request
  name = params[:name]
  # ruleid: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load_file(File.join("configs", name))
end

def plain_load_through_an_instance_variable
  @raw = request.raw_post
  # ruleid: ruby-yaml-load-untrusted
  YAML.load(@raw)
end

def unsafe_load_a_bundled_config_through_a_local
  raw = File.read("config.yml")
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(raw)
end

def plain_load_a_bundled_config_through_a_local
  raw = IO.read("config.yml")
  # ok: ruby-yaml-load-untrusted
  YAML.load(raw)
end

# `data` holds request data in unsafe_load_through_a_local, not here.
def unsafe_load_a_local_of_the_same_name_in_another_method
  data = "--- :ok\n"
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(data)
end

def unsafe_load_a_local_set_again_to_a_literal
  data = params[:x]
  data = "--- :ok\n"
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(data)
end

# Where a method argument came from is not followed.
def unsafe_load_a_method_argument(data)
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(data)
end

# Only the document is the sink, not the keyword arguments.
def unsafe_load_with_a_filename_from_the_request
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load("--- :ok\n", filename: params[:name])
end

# A document this program dumped holds request strings as quoted scalars.
def unsafe_load_our_own_dump_of_request_data
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(YAML.dump(params[:prefs]))
end

def unsafe_load_our_own_to_yaml_of_request_data
  prefs = params[:prefs].to_h
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(prefs.to_yaml)
end

# `request` and `params` as a method name and a keyword name are not the
# request.
def unsafe_load_a_response_body
  response = http.request(Net::HTTP::Get.new(uri))
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(response.body)
end

def unsafe_load_a_rendered_template
  # ok: ruby-yaml-unsafe-load-untrusted
  YAML.unsafe_load(render(params: { id: 1 }))
end
