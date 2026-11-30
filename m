Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032272;
	b=AiCmKvHXg/B6Kiv7O5VJaFbFo3HAB+Q0S3BqybTLRxtQYKBltTxYcAr+Cw7mBc/Pm/uS
	 9xAAHQA7GaC1nPQO2vbjBQmnkpx3XZzd2DWYy0s+L96Pwpjy3FuRIo0igLSAqdFymyRba
	 mvXe0CLqpo+seYvBk/IIA9ZKUeb6ZplxXBtwKeRTMiBIy21vpbVuj2MrF9wRKEuI55XTH
	 lC5pZC+iyQyIE2N5e8PwRvLwOiWvroIrXZ1mrfKyhUwmhpQgkrKfHs5rB+jvKrhuVXTjw
	 ELKeZPqimBMpbECC/4ZwRF8+C4nNcozgXzFwcZmlkOVeHkAi6nQYsnfKRpw2Wt7nUEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
	b=f/n7dDeQrfhxvEBWO7DQ4TnsSinJDh+4LaktgaMSzvxihSENrOgtjZXcD6WntCXY4SOR
	 9RbqTjc3U8oGT0cs/G9otpi6L7B4NOBWMTR/YaxM4nMjSSDyyHUTJPIoIqlXPzGPw+uh4
	 oVB9bMCBAdCLZQBx3NUmLlnXkTXjMCC2/ALKqaNi0aZPhZKtrhhFONFAh4qfLnb9ZXwkH
	 god1uzGex1o75bcsK0eU/n67v+9oUrzyELPsBUuxUPa8ztfP5UHvSv0PCfxNKPEw598sT
	 Q/HU4ReenZcz0u2hN2eQWF3S6xlgf9NvVoGq0U/NYZ1J2DqaWgBOVK5eeKdxZxpig9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmRYOpZo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NIOI/8JV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E95C606A331
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E95C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmRYOpZo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIOI/8JV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VC8H2004321
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=; b=FmRYOpZoiputgYnq
	E37JSbJ0uRFf4xdYKBpZFWprTB+OuyQYwCsb5U/eMznUB5JL7JyBmPEL3k/a1gzx
	l9wV4N53Z8017+3ZmM7JcJEfJ+1sGwh9n2vD4YsuImnoDO4f6e63DVONVCqB85x0
	kI/gTszZkvmFVs24SySLOnpnoezZeNWBlJkDUK4Z7CpdKNgZ4VsUsVD/xM0M9jri
	FvficSUU2jBq8muWK9AJcaDFZ09evE9PyNh1op2axpjg8/gEgSpUNi05ExnAL3Dv
	4NXmQ2OPdfUQNuZUuFndFO8P7PLHd1P9iGi0eSzLfEgz4oCUzvhLoQyJ3+kiYdiq
	uDtTcQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gqck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:10 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16792371cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032269; x=1796637069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
        b=NIOI/8JVqDUM8suy6LniZ7r3cwPT9dd5PYolvQ/2JRRWgr7iS/aYgadTmjeAsuDWBz
         Jm8sLfSWLyhANOwwspPty8cWvlf96hkNxEhfTITrcOVbF/b9Bgy3unEmHgD0cHJIMxup
         e48QEGlb9rLvtkPMC+ZZYlaKpo5kQG4LVXVKuiEMkuEgNvqK/LcuYgfJBrgh2LYPxLsn
         4g1z30KirZatQCyft4CAIq61A2OttawCfQFQaL7ssZ3A2kLK9pKWWugx/uvsf6i2/vQ/
         srOSJ1DWi5LSCMsugT3QNjJxcKhKDikNeJ3uH51BxOzDYUdW1cdUkz65lUqf+BpKWbzi
         fNog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032269; x=1796637069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
        b=eeO1yI7ttpNr0K82fd3eEoupG72QA1i4CTSUY4r6119xzY6i1YV5rSaG6LC60Myp1d
         rud+qncGlw7smzFuhLkyT+GpbezWs3C5ZjdkS0PRGFUG3+/O1Jihy9hmcoJLeEGHXcmq
         /M7rqSUtFK5rzBiuAk9IBVvWwtrncGKPfuUOp9GfuoORUV//Q9Kl2F3YYHr1Z4YXV8r4
         iU4g6/6FJ2JExlzcNq7XrtG1KxqgTB4B0P49BB94LwPkLGQlLQNA+2sVn01qysDE+ssE
         zm3SJEIKvj5dcYus0bG3vvbEEbyTW29rVJmUpt8BAXj4UhAO53Mk3BOQB4pJBfpxy2qc
         jeqQ==
X-Forwarded-Encrypted: i=1; AL+hErFjikChFTQUMpPFsGZQ87lOkSzjzBgSQ8iZ70Fjt06x1xkbc+5JjzvYnqEvNU7dxx+Qy91f/77HD8NG1Fex@vger.kernel.org
X-Gm-Message-State: APuU4Z+42lTlQ2fYm6tLflBz3OCOlOjDrC0mSFRtSVc3vAMFVjBDihLW
	rkGtNtm0MyTvDN01K8Vc4RTQ6Z6C9uOCeQfUlbDA49T6+vvYcKyleB+YvMwnWFJcC59slYDQL4c
	g0g7LRgkg5Yy5oGfwkxwkJVQmI60rLVu/AS/jAKy2tikUG6RdArfxs7Cv45WEmnSZEZXw
X-Gm-Gg: AZFdTZfqn5tYEctJylVpLI7ThBlfB34Q5VdbhKX+DFLOMuPOu3bDMvUPWx+KTZqXR7n
	Mf+NSrUqdRhFXuxXzMMtc0GM8cRnVkkcN8ySGHUXAvtIM+UMoKq86or2rC0RN7NHuChjQmOY5++
	Fnzalz+E/iDRep3m59yaWuYsJPbOeDZgA7xgbgmprAyi8XZ68+F8zBlZZAe39MdYEgNJnuK65ci
	lzN0xDpeBt9bvwg3KEqAxRzYefMpgeLdhpsUjvD4ZHV4X/fAvELsYfW0IOtJOZjs+SUlelybiEr
	gGcfyZAQ2AtYoQfvKK3oXT1x/pAORJCe6dV7XOdD1ylBgGq8HeI4Ifb9iMHv3zd/f1/mD222TWt
	AyWA3KPwk+Dl2gI9VBlG/3rz1VN9dOQoFCNtj/ieDpj4Hpto9X7cYX2gxlbDJOKwxvbr6t7A=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr583465621cf.0.1796032269453;
        Mon, 30 Nov 2026 01:51:09 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr583465381cf.0.1796032269073;
        Mon, 30 Nov 2026 01:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:08 -0800 (PST)
Message-ID: <b24e9e38-e54a-417e-895d-2db5c101b444@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:06 +0100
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
Subject: Re: [PATCH RESEND v4 14/20] arm64: dts: qcom: sm8650: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-14-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-14-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3wMGXRGzpa2e7Mh8P45cxeQJ48juZFIQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX6BzoHt2dCIZs
 T5ifoM49KCcT4AlSb1M15m4eKY9P0Meq3x+R28D4tdTBddiUNPTVfUCz1qVbI6DMgLZmGR3xGgl
 Uouezkqy6fUHy39lJ/YFtdZI54uv8EA=
X-Proofpoint-GUID: 3wMGXRGzpa2e7Mh8P45cxeQJ48juZFIQ
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d470e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=-6LNK2qfndYdNMV3lHIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX6Cxqz2yqmXhQ
 9NQyPNXtlG7pUwK0q/cXzYa9hrnSl99AmN4lBPEoJxNyeqRZeFALmYx8J73FGUDR8D6PNdhBaf3
 ePLHYHHp6Eo4uilCYDUUziprcMZMM8v8R7Rfr2Fh0wfrKgoNvWeJE0gwG/LaGzyhWXyFXQKwv+S
 PT4zP5lR8nIjiF9cIbkxGS/XHVHLLJecNXJugWr82PaF2R/ENpQqIeJ7AQ++LLRGefVJxd6WuBW
 WvVBz24H1qbbh+oiV+apzYlelJtG8vlHHuDMHc1h+uJM3/4xFSS8a3EcYIzpqXCptf5EPlaBTNg
 pn4h+XA8d0FNelWgFKJv+7DOo2lQpQtKwRHtFOMguNA1rqidQsbBi09AX+vWgpzAS7+d7fmA7iH
 fc6zLcGMIo3jewZkfymmmKrEa4GxrZJ5x/U4XNA+ru+9aU0HYc1DwunfwwR7E4A8B03y+5wst0R
 Ai1KGkFkGrFllLAA3Vg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8650 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
