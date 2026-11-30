Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027104;
	b=5ZtVczBaJoGoUByjV2g8hkoK9tt7jYkMWJCdGbgGS3muiXAjejAhRRaKd34ehykZlKWV
	 1rxmgS5HeoMyN6JQMn/bUehzvNuI9OwtNNxsyMTrN4M4CNVFm7j/8uUwyoKl9seisy+di
	 Mvk0P/+5XcloK1Bh3HwZwsH0jvIInsIu0Y/8pdw/1mYmJHGc7LVC/CbCoiGwkEptvGL4A
	 AkEL+oAxBWTqBpfS7AtWJe0X2hyxwOhJgpsfT2f1w1XYqk8LQosKZuFClJ2DfX60wNe08
	 Mx8Ayg0USCv5ffmoz27qt+PJ0F0Rrm+rnWVcSDkTsYIXygZKJOumMXS3onU6qNTvacg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YbSBhagiafirHB9SM4KeMnMUZ5YpdN6eUgUxtg993LM=;
	b=cexdU/J+rNRvmmP3Wg5PwszuYF/bBHL7r4ARuVoS/qLnmIftPdTVJ8pFk4SL+FJqmygz
	 lYT8Fc8zN4bw03XESWWfTZkptX8V0iBwj7cDmcj+AgfMXbDTqpYkjZWy5VBYaaY4WcZGU
	 M3eWAkAvXbNmG2sI//QKz9EpzCCu2gWruM1Na4X5IR7Ddo9yrBArB2oFIsJTq0MBj1jr4
	 se/4EnQG5dHdaDXAZzXV86cMKykJOseZsniPvtf+7DX+7WDHmc/lxVxCps81f3COqdJI0
	 ecxVQ69Za8Ag2Ft/MG0jdNalwHhd3C/OLGhmoC9GNob1E/en3vDkMBeRRM9wkRrpatQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFwKJaHH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hk6MgNMf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E91606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E91606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LFwKJaHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hk6MgNMf
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GNLD2449021
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:25:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YbSBhagiafirHB9SM4KeMnMUZ5YpdN6eUgUxtg993LM=; b=LFwKJaHHBnhbaVza
	7jronVvgk4tNAtpOvDLpkPldkNSGZiWNlPeooup0mrezY+d+W9QoIKk7eJce7G/D
	nRaPM903ofT7AaDqPuQLlnUcZmm/U0rUsUSQnEFHJqaNfPHFzKVfB2IJZ6kMhI5E
	BGKPB05JdELII0c83ygNHB0KhiI0u66lAQKDozDwQUCTieIZ/BZyYP3VEuA3Yu+y
	PbHbtOTuxgl+kTamXDVc3j5Gtey611ucZ6OBsGg/3QhEc7AkjZq7Lt0SBpaQUFXb
	FWydDyhu20whtikpdScAU3C1aYAKcjplDDWLLX+y7J2O2exK3qZeZN25z9gKaJag
	Xlsc+Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgnm9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:25:03 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso9994351cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027103; x=1796631903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YbSBhagiafirHB9SM4KeMnMUZ5YpdN6eUgUxtg993LM=;
        b=hk6MgNMfKABjYFSNmia2/Zti6i4KTE9zUAMED1YiEUXMY8w+6UNuyOtLBcXXyok0Wq
         ga5yWbwp4njxQlwihqWC9wjb23xwH7iFWS/cVcmlfHwFF3gdBf7nNte50eBXU7cHtfq3
         XIY/EbvqPFxrDC7rwxTN3hAFvMaoYvpn8TCoxKUVoLneCJNWVehR3ieowxd7D3lVTBxI
         bE3tCgz+nWR5gtL77P/G4GfAQNRV/7DKBca/kOpnMhkHbkexvVsrFbRBhxXECl8FByvn
         YL3BtouQcOVL8H93YitmD1uvd7hbwVta7pQ8BVoIROEojg4CptSbMp9W68y3SY+ptkSq
         OwSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027103; x=1796631903;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbSBhagiafirHB9SM4KeMnMUZ5YpdN6eUgUxtg993LM=;
        b=iox24W/wIkFSVEmt17wfYrH8e1IBwM7Dt9g+tYhj7DbuVGZUSHaFWXBH6qfwxiIL+1
         n6GD9tJVCgw1yDmvN42NbnCFZGt5jesj/7ThJBqgYN6TWVLB3iVZuoO0gVKAx1H6JkNJ
         uNx1oplA5IPRY8/SFRRPuTrjNZ/AWQ1NHlx0uqQeFdhVCV07INFxyNPuUoYmuweBw+4X
         tim0Adkk0ktm75MWNvAXFBwjMDVfrPaQ26NmsdpR5MwbqEulsxUeUqft/4z0F2LS70fC
         ieK81mZZ8lKgd6AlCH+tgu5FakO3JsK5/j++Fiue6qeRnVSIhO9NZvOh9+RCkHl1xQcX
         0/sA==
X-Gm-Message-State: APuU4Z+8kV2pjHt+iM0QWr6kjVaKmMC+tZwRyEHvqDTSpuamdtzVzrNZ
	50wVE2DSwYH9X+wKdAJ/xspw3/RVw461fVk33nKDNEboYx2hbjPerVJ4UEri4Syd9EGyra29zDz
	rUXZEpTX6rj3Q2JIX6GELJaLYrDdcV4IVk8zIAsSYrbRFxjeCsFSO32uGftXhGjBugDAr
X-Gm-Gg: AZFdTZfoFFRXa3nLh8tAzDgF3QkhASHioH+AAJ0NNyyZNKHAzj19Z8vB7nwpXAJA5KD
	nJG7i0DFbaKy8OOPW7d4C5Tr8THs6qYPty/quEqAscHYZDuLwPkV7liFFcK2loWinxRYwX1HWhC
	2T0FXyqyClOqMenLgisJEq6uYLii43k7/ZlKvY/oHsbUh2/JepJ8kH0DiBdZ9cUu05pW+HZSw9z
	oi4AAPbZdaVB1JydfqOyumNUKKFl0crTNbDh7tTck/X14p9XWVdVU7RvYTgRAyVyPT2kuPwVb3P
	Mpj9VJFE7TN3b0x03cpjK5dNQpPgi+tquKQoX65gty/52n2+Y8bszRYdWKRk1J88qtA2C5Bj8kM
	6JEkHRYbxdQlkjR5+yYX0irOH6U9KwAsbukirzXLIdEZZ0OVAtB1MvNCUDbf5hm9VLHFOvFU=
X-Received: by 2002:a05:620a:8807:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a410cbdd8mr702795285a.6.1796027102774;
        Mon, 30 Nov 2026 00:25:02 -0800 (PST)
X-Received: by 2002:a05:620a:8807:b0:93f:740f:5a62 with SMTP id af79cd13be357-94a410cbdd8mr702791385a.6.1796027102319;
        Mon, 30 Nov 2026 00:25:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fbf0esm14062227a12.23.2026.11.30.00.25.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:25:01 -0800 (PST)
Message-ID: <134a9277-97e7-434f-8bdc-bd79192b2d9e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:25:00 +0100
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
Subject: Re: [PATCH] regulator: qcom-labibb: use the platform device in
 dev_err_probe()
To: Cong Nguyen <congnt264@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128164039.1831620-1-congnt264@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128164039.1831620-1-congnt264@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0_UT5KNUlRunqrpEe9AV75d7Dm7-Qf1l
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d32df cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=IZnxlIq397hjSffwkcoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXwWec3ABD9Lr5
 KIgr0y4SiuKgx8pPU6SfPB3U9wJGNAtTyxZ6TSFBXUofGlDJcskV+Fb+P7zNJjoqmOE2XMsFs/j
 pqWb/itINqudjb3bevANkLHXV5DLsak=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX7xhMQUo8ASuE
 ZrjoqAfF1rm5iVm5yq3OiRw+k4QvFWrr0PTSm2+UVHxnrPhUzIYAHraom8E32O2sFuUTqKQovL3
 U08oe+wwBr+JXR1hkOVDqb7hpvHjHdJogf2nnsK6iN9iGhRlwYLOyviEYjnjR63EWHzzHoOvT/j
 LrMN2C4bQUmkarF2WfSf3XizVvbAAL6M695z7qF8sTsEO+hLfFD28WEQCN7//JWKxgEwdtAJ3si
 VqwbUl+dQvdDEyzEtuKj5oUW0Z/9U4bgoAncMTaOeK2fDTzDjDzV8HFbZrrq7OCNCHdBiqa4lbz
 BOPtF3dzlUuDuVdlmjISSdeyyk7V5VioLGbBmiPhsd3mEbQ+iYtNg2Tf6IxWeW3MXYbrQTM2ixo
 u1UKSqmDEJ6im2B9CyuhFK70Yz4ycEA3i5G+C2IqpyvK5pfTVO5KNkThl+A51ORZmctR8kvnNB8
 AbtfzLyreqcQ1YKCBKQ==
X-Proofpoint-GUID: 0_UT5KNUlRunqrpEe9AV75d7Dm7-Qf1l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/28/26 5:40 PM, Cong Nguyen wrote:
> When the short-circuit interrupt cannot be found, the probe loop calls
> dev_err_probe() with vreg->dev. vreg->dev is only set a few lines further
> down, so at this point it is still NULL.
> 
> If of_irq_get_byname() returned -EPROBE_DEFER, dev_err_probe() passes the
> device to device_set_deferred_probe_reason(), which calls
> dev_driver_string() on it.
> 
> Pass the platform device, which probe already has in dev.
> 
> Fixes: 390af53e0411 ("regulator: qcom-labibb: Implement short-circuit and over-current IRQs")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
