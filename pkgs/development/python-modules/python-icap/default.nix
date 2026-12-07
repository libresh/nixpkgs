{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  hatchling,
  hypothesis,
  pytest-asyncio,
  pytest-mock,
  pytest-timeout,
  pytestCheckHook,
}:

buildPythonPackage (finalAttrs: {
  pname = "python-icap";
  version = "0.2.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "CaptainDriftwood";
    repo = "python-icap";
    tag = "v${finalAttrs.version}";
    hash = "sha256-qcIsBV3zuYnUF0r+5YsRmibSVmvREt4VbhLs3vUtpDg=";
  };

  build-system = [ hatchling ];

  nativeCheckInputs = [
    hypothesis
    pytest-asyncio
    pytest-mock
    pytest-timeout
    pytestCheckHook
  ];

  disabledTestMarks = [
    # require a running ICAP server (docker)
    "integration"
    "docker"
    "ssl"
    "slow"
    "benchmark"
  ];

  pythonImportsCheck = [ "icap" ];

  meta = {
    description = "Python ICAP (Internet Content Adaptation Protocol) client";
    homepage = "https://github.com/CaptainDriftwood/python-icap";
    changelog = "https://github.com/CaptainDriftwood/python-icap/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ unteem ];
  };
})
