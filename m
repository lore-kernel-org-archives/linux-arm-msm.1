Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041934;
	b=I63VeZempQBj+fQcAVjYIeF5ixMdSSthNcwRyHwNx9t3v0aGVm/u1Cg1jTwvZrmin865
	 R2cYDdAXFu6I6tah0PWr2FDmTOb0PVbrJmrEY8VGIO15MDwz4EomBJTjLJxhovuRYTmF4
	 JFbwYFG6bwF7KNRmJt3gygl/j19Z6cbRIVwOansCwwJjwk7OP+9u8rkc4XQU2Hs9LYHtP
	 iIjifM1WLIPiDpmrWCep6EfhvdkdPTpG2BLr2fG9zHBYkGiDPOqAWldWraOQZpw83n1jW
	 CuJTeO3+t4ogGIRIXw7LehUAMk6yAy5h84Q2MIJ5yb6xgVWmfV2izE4CD1/e1bcgxvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2Gu935PpdmXeJ4eXzZ6YWELJlcamil1dy/pvlLO/soI=;
	b=0rDWmNov/tiQ3fQPJmDdwQihvc9csWEK1AmDsQpx8dSFN1zN85NuFzja7dVjOwjjQLkH
	 QuJNs6ss2S9Q5H+JM72ElokVM+XAtaRZYPXZCXA4Kzg8xGAo96ZD3Lrkp1dLi+6bs4z3Y
	 hZnMdI+WwPGpLI065m7AAAMzyE2AHkkApVwE1YmcwsiZdrsWTQnvI6UYvmpfl5/FxrMJE
	 E9L92WfQJCOfKgFhWqajI3bDTSSa0iO3pUgYqckBf95pVPXXVNwPgL8T9ywCwolKChmkc
	 xd4eIA3aduUS1V6r1NC5KGylTx3bO2C4wUKNKt6iE72JhId9E7tMFF575OXfZz9oW2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W7jEJynW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GfoLNfvU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D7A606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D7A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W7jEJynW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GfoLNfvU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VAPZ2284468
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2Gu935PpdmXeJ4eXzZ6YWELJlcamil1dy/pvlLO/soI=; b=W7jEJynW006mh6rB
	CRIVpGMSTqEeozalF0US8X9PDqqNFNNuwKlm1lAJTqDeHhOBzgGW/DDczpGatOnZ
	Yu85xTDm7iXaiOqTDQ71P+bTsfMoiEL43816YjEj5e1G+6QtWktso3Aj5zLZYepL
	3+oxtyGknXBudBLIyBXJH0pgS7idC1CXoTZvRuZZ6hAMdU8tXVwcEqvs0+kQWfKf
	XUyeEIhLcRPzulSrKDCN66xZEnzNsYIPZwp2EAxt63vAH2YIgv/DXtwJ6sqX/ika
	Ia9Lk0uXo+EwoNmQV30eTumT7TzNQfUbhQAetHIDT73ikiMSSW7ASQ1XrbUb7hg6
	GF19Cg==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrykj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:13 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5734c551a7aso1431467b6e.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041932; x=1796646732; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Gu935PpdmXeJ4eXzZ6YWELJlcamil1dy/pvlLO/soI=;
        b=GfoLNfvUWoclAh6howSX/sV4QkYn2//qpcM01BU0ltwiIDwz0VFkX84CsBYE9yRK27
         A9VQHZBGGnHq4qLmbe6t+4kvXU18mOzakbrWmmF/HsX9ENG6CimYm7gxXkZsqjxk5LVG
         C4oIZQK2oVfjzccxq1o4frolk36wx+dgDfwM/gZ42CCC7OCFItAEg+2RYEAFJ+r8RkVf
         DL2Vq+P8WBGwrs+4IBnVH9cYuxIzxBAdr1TQv9SGwcJ1kor3SWBFXAJk0VJ3qrI+ut//
         uSkIIAoC0EK4g8Gan3dr0hm8aedEGBlZVo9TiGH95IlllpqpbsMRHbik5GqqxIvRvIea
         PN3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041932; x=1796646732;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Gu935PpdmXeJ4eXzZ6YWELJlcamil1dy/pvlLO/soI=;
        b=fjY1f0WoVMZdnIKvu/vKmX02cnQvxuDi+NZrfal6g78iiZPRD7mGgirDFHWSzuTjDW
         mzoZbAqQ/AdZSFTKx7Kr61TTOoQd/PZUR5rbdOExMM4o2nxzvb/MCjxBBUCh76D5qPm6
         K7C1CssEsInHXw3YJDFeQuxMKHsW7XTGmQ0G8O5BELUaA8EuWt3nJNb9iOEvb+PQSrVO
         CmrxTIwjGKHfNQzeWxkU17MBzBq3wZHsZLmZx488UqOp1BNs9GZcEdcBYutFgK2OmCud
         2Hqmwq4hpjZ2oWMpmcEGtD4ESd45rlOBN14wiImORkOQm6jR2w+ZmOC+Bx/1Av1A3Q05
         lLig==
X-Forwarded-Encrypted: i=1; AL+hErHJhmMM3uRkyX+75oCkbt/z7JxwfeGgOy2gGSQEoJ9TSv/Ctxp2bauVSntapmqqa9m9/UEEgQM27VJ7mChE@vger.kernel.org
X-Gm-Message-State: APuU4Z9evaMiTXzefprm6FHwkkyk1L8GAOUzrLx/ghPmIZWX1tt/3mpE
	rn5vkPPFRiPhiiST5/tOTfLZEI3L1F1hbinNTe/XAoZPXzKEvjXjxgEiURE7wSSLIiJb0TNG4FB
	/4IO0Qk2Qyq19purLpls2OnRLL6AgD2vNBex74u0+vymYAKoQ4kETfYJ489d50gSXQ6Tt
X-Gm-Gg: AZFdTZf2QtWkWPBwa5e3RGO/6tx2AlU3behCbnyhglwzwt+W/YqcWzw/NSYtiu5mTYr
	ZS3Xm8cHI/p7GNcEWM8jZxd3yQKXwcqDEhLlNkCtHy3FFL24EwJSlqpeooIPUh9v17b7+CKQesR
	alKEEHo/3dRVbFKkfgPXVnOnisQ9Mfzg89ccRgjGiRyIKDofFHedNyoqqitQIsPXHIYX+qEQ8cF
	Sa7fbRHhUHUfoa810p4dt9jzAMfkLgnPQOQ/zyWMUxV/zT6Rgbkaet0snF7JIC+bvJt/y8cJE+N
	3vVcHP78vUyMB0PCjbeERn6zfFqPobiMvCsFXB2yXfBbAV5+RQF4AyKkXL0lLJHBP1hJGq0A9E1
	0b/EuETA6tNW4viIKlCZHtSICEvOn4MxfmJ6gWX9LoY1iyCVbzmNUnZdc/DruvvFLoTipYIQ=
X-Received: by 2002:a05:6830:a251:10b0:862:b0e7:e2c7 with SMTP id 46e09a7af769-863154e42bdmr39033552a34.2.1796041932505;
        Mon, 30 Nov 2026 04:32:12 -0800 (PST)
X-Received: by 2002:a05:6830:a251:10b0:862:b0e7:e2c7 with SMTP id 46e09a7af769-863154e42bdmr39033491a34.2.1796041932026;
        Mon, 30 Nov 2026 04:32:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1154238566b.23.2026.11.30.04.32.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:32:11 -0800 (PST)
Message-ID: <b132d257-d7de-4606-8b7d-89bfd826534e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:32:09 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] remoteproc: qcom_q6v5_pas: Shut down the DTB PAS context
 on start failure
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org,
        dmitry.baryshkov@oss.qualcomm.com
Cc: neil.armstrong@linaro.org, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261130121801.802305-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130121801.802305-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d6ccd cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pMvM02ackiwtILP6LhYA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-GUID: iV3e9z-YCYWtySqtMQ37Vt1BiUvtV4mM
X-Proofpoint-ORIG-GUID: iV3e9z-YCYWtySqtMQ37Vt1BiUvtV4mM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX7wfVK1MYOzXX
 3xHavl7F3qOx/pv8dz4acsfKtqAQl2Te9EbzZaMEUg8dhAycsQ4E8e9Bmpi33viKqqgBaVzkA8z
 sMuz+jBplO2LFv225ytlkOrJ5LHWZRM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXy8uAz4XCUA/c
 dBQC3bodtx6O0ce3BZoByWyDeRe8cyirA0JHUqGliyQimTwcjOpNf3cqxpz6z4zYNeBrU9+aNCp
 jJGU4GgQ4i2GCdfHYxnB/elxn5ZrA3GjhZC5DOvamEgG9gCgGoI/t9IJuiyTCztQv39Iqlxx+23
 nF6it1KLHmtNA7qDu3TQ8dkQnMb5+3xVs6bQ56IzvFisxg/z3iIpm9tvTV7Gl15WhkWXorJgYl2
 /pnnrykVCqfl1S2FJRvjFHN3+poXUZ1S5+2sNnHUGnsLwNrsUfUcYBO03kryAUAtckO2uU01xJM
 gEDNfDt3fR1KH3hhgP7OhDVX24KDRDu2ZPtzEo2a+odF08aTtlUslAIktzL+LdqayX67qjVWcZP
 GAiMZJIsfVKqS3FxO2YBu+tX1bcd+tuntpEqbfHmvUCdndhVYlXfGLw4SvO/za3kFs9CEXb67fg
 V+IflP7qBTn4o20kBIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300049

On 11/30/26 1:18 PM, Gopikrishna Garmidi wrote:
> qcom_pas_start() authenticates the DTB image and releases its reset
> before loading the main firmware. If anything after that fails (loading
> the main image, mapping the carveout or authenticating it), the error
> path releases the metadata and unmaps the carveouts, but never shuts the
> DTB PAS context down again. Only the start timeout path shuts down the
> main pas_id, and qcom_pas_stop() is not called for a rproc that failed
> to start.
> 
> The DTB context then stays authenticated with its memory locked, and a
> retry of the start may fail.
> 
> Shut the DTB context down on the error path once it has been
> authenticated, as qcom_pas_stop() does.
> 
> Fixes: 29814986b82e ("remoteproc: qcom_q6v5_pas: add support for dtb co-firmware loading")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
