pragma solidity ^0.8.0;

contract MinimalistDataPipelineController {
    struct Pipeline {
        uint256 id;
        string[] dataSources;
        string[] dataProcessors;
        string[] dataSinks;
        bool enabled;
    }

    mapping (uint256 => Pipeline) public pipelines;
    uint256 public pipelineCount;

    function createPipeline(string[] memory _dataSources, string[] memory _dataProcessors, string[] memory _dataSinks) public {
        pipelineCount++;
        pipelines[pipelineCount] = Pipeline(pipelineCount, _dataSources, _dataProcessors, _dataSinks, true);
    }

    function updatePipeline(uint256 _id, string[] memory _dataSources, string[] memory _dataProcessors, string[] memory _dataSinks) public {
        require(pipelines[_id].id != 0, "Pipeline not found");
        pipelines[_id].dataSources = _dataSources;
        pipelines[_id].dataProcessors = _dataProcessors;
        pipelines[_id].dataSinks = _dataSinks;
    }

    function togglePipeline(uint256 _id) public {
        require(pipelines[_id].id != 0, "Pipeline not found");
        pipelines[_id].enabled = !pipelines[_id].enabled;
    }

    function getPipeline(uint256 _id) public view returns (Pipeline memory) {
        require(pipelines[_id].id != 0, "Pipeline not found");
        return pipelines[_id];
    }
}