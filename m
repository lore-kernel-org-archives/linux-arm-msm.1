Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986127;
	b=excWKEfe7S+Ti3G5HsWVmQXVyaNfoYhSLNqHltmxS+8sufSGmFuiCEDwef6aoHAnQH9Q
	 rLTok5/4a1bJwCzdf9T/8/FfNYYED16Wg87OUbo/3gfUxOWfUT6WFywXaohxu4XKdH4Xj
	 Q3CkKjTAntCqsT1zOoYKkcNYmJ1kORO+JRfT3f7TF6TGzxiPEp1ETAfhX45rRftwgpdS/
	 Z9/sCEqR+ZM/Q3Vz6xfCivqrjV3ZEp+sHyBosucqX1+pJv4yZZ0t0tiVWUIA26/h6ND/l
	 liIdkqQnJGefUR5e70SAAsnJgB7Seboz+Qk+jPursE9bGMZc42PFOwi7ITFHbsdz+DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9NUQHp1pdeqKjyNyNQg1AV1hms8kFO/qd+8W2SvAYj4=;
	b=myt0g1uS2WaslhF74YVffZVbx1gxTfd0pKNMfq/9GMf40Z18w9oqf1LQw6VuR0cmlbwl
	 D8h9CDNDFqWi/wGMpoQC+4ybeqtHMFU+Whh8Fkkgr275O+xlF0V3F2NZ3AIPJxLS82rxm
	 TSseCIuMzV8QDjRmS+TOpSRdxPsLPkjmvbnOxzUoGK2r7+R7se7MWxJFKgHLRFcxWJ/Qi
	 8EQSwQ5MpSxvwL2JYbixSGyGQz5OvXw5gyh0p9YlYli/mW9MID33/bz+htC6XQ0Lkz8OM
	 ZqOEC2HrgSauUxbk2I1lb6tZJwWShZQoYE39zd+t5aSldIYJJmG1YlGe+uExAzclqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlGcUlzf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNnD2x6J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96DF606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlGcUlzf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNnD2x6J
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pV3n3513050
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:48:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9NUQHp1pdeqKjyNyNQg1AV1hms8kFO/qd+8W2SvAYj4=; b=hlGcUlzf5lT0AZ9W
	Cjmxrf91sUGzLpVFdyvBvO9ABHBpq/3Yc3OSD6573qfim/VFjIzqmh/+lqofTExt
	sby7dt1p86jB1Ty/CIw8Zb62jFVaNHkVl6pRTmajNG4+esvAoch2jveWVCptBkvF
	gIQrKr5e+EvchcH2WcwFZATq5LYAqMbllO6K/pNvn9sAyKHNAB/5q2aiiRvgrvZj
	zp4+4bkM+IH6bVvZyseYhJ1JL4RkhpN1Kq3806iYOlgEliRJv2Qv43TJsx8Wc/38
	bKAdFvhib5vmaK7DtnBBotD50cfwKupx/aPrc9f9M47SEoiLsAvsSCasEv45jzkE
	LcleSg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdaxbp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:48:45 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921db6a09fdso935786d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986125; x=1797590925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NUQHp1pdeqKjyNyNQg1AV1hms8kFO/qd+8W2SvAYj4=;
        b=VNnD2x6JEOFOo+/syWfQyd6QVRBlcc/o8nviJ17TOBh7H4ltT9bkpZsEa9kjLo9HUB
         YvJpiFbRfJbYIx5pG7IYfQd+edIYz/a5UbrCHUp0goNJkfx+r8E8aIbmecD06ogocxWv
         MnY4VINa78/dbJKD+lgyXxCSPoSnGVQAcfYSzzzc4IF/yn5Lty0VhxH2L+pr6ipdzw/R
         KeR+/bi1Ad0GdqZACLDAK05S2jh5V5SGwlaF+1NkMo/styfT2Ue0Cu8HhHnQ2wuKSDvz
         TJJ/Hme0a6SEML2vHO6E6INxNIqzh5d3mdWszIbnAU97c+J6+7Tfa2g/i6PhpQBhFwf3
         Y9+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986125; x=1797590925;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NUQHp1pdeqKjyNyNQg1AV1hms8kFO/qd+8W2SvAYj4=;
        b=JbHBA2bnbTBV7Ah56c26YmO0MfxK++V2lEM56BZQTzAbBYeLNT660SStOrtYK5PpeL
         +24F9ZkjGly+l8T5wiQhNWYsiGjgx7yVylzUgyhTsHopZWrt9cnpnwA0GYrc0fgg1VAZ
         vu21hkpY+xp4LKT9OpD0HUJ1cfCDsdZN/uSpZyTf+077JYpFZDlhB2ePGDzgrUw69cjj
         wIDKzBhUdDVpbn3eNxZe/i9cCBYJQj7S7ld2Q6BQ50Xb84QNqtlzqgfw0ZJEZQds0L6p
         97xBoMayo/Sx52H5Tx2grJGku6d/ih2/sH6AjIsdn/ibwSoUqNTiEz0GX3r92EEkzLxa
         XkNQ==
X-Gm-Message-State: AB4q+uHG9hz9mjs8A/ulvgoNKqmou5TsxzEIrGgFv5xkRb0fHDnUZCXU
	v6Et2kQFgEAYZs/q467YamTVixTIbq3OSu8E+RrCMwSG5ZiQqN0whJOKbqiiHc7r76c8AvccTxT
	eLEedlgRQK1UADx4bIO4eniUE60azCHQ3+45/U8lZp5xEYPL+5BYejQcyDEBfQz9Pj2b9
X-Gm-Gg: AZFdTZfUGwd5p7SIgLL1hgepSBjqezqd+KZkNiJKOPPCaBVK52qjrXly2hrPFQM4p5t
	BDOWcSpxjt8AMaVcIOQrYcGrSggUQ5xhukkn1Kp0Mhp4AAdHFPEj1ESuFZcoxrJx9/Ec53GvWyg
	xOgOVP6G9RBvEKeKNpPvEpc/P47EC6YDcNjkEgQou5Tc54gIJLhxCzevSgNkDKDbzde3o2EtETV
	+HnGTdszzbImr2cgINhrNwxYDNhVObbKEx6UgCd7vxUy6m0Z/zWan6GG6cSd9d4H4RdvkBPSyNq
	BlRqvdweq+Z5SiVijyp10mziYzDFLD6IBbeXtwEqufeVhlvhqXvm8CILF2AuIOKTKhtcQs/vR+w
	X+4NF25b35z5QOa40clBF9brVwNwMxVeHWwEM4ifmo20x6bQI18CxjyLviTqjYTU8X9PsX4M=
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr42989606d6.0.1796986124644;
        Fri, 11 Dec 2026 02:48:44 -0800 (PST)
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr42989086d6.0.1796986123987;
        Fri, 11 Dec 2026 02:48:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094ff44sm69342666b.26.2026.12.11.02.48.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:48:43 -0800 (PST)
Message-ID: <5cac92e2-0367-4fba-a0bc-befbf5cd5351@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:48:41 +0100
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
Subject: Re: [PATCH] Revert "arm64: dts: qcom: sdm845-lg-judyln: Add display
 panel"
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Copd6ClWwNFYl0EWoW7JT7QfHc54iXpY
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd50d cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=9TGfQBrFM4mJAvriqLkA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: Copd6ClWwNFYl0EWoW7JT7QfHc54iXpY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX5NqsCrlq3Slx
 a1UqlNYdgpTkra88KoueQs95emOg3pprzg1SpCFsA6qksOtNXk0YXhFGskcMFT1pC+18lpWZKFh
 ihRbqPJf4+4yu/dsYNNipmBAMlD/mKMEHCvlpP+nP/pxlKJm2agC2BFiry2seNoUO7D6w9+WbXK
 rKTp9ep5VVFJatyouO5Hr+EhjVF2RVnn0SX99AhQeodnMnynuJF7PWfXXrcwILdRDEm6CBwl4R5
 Wjn6qHVg6xrrP6Xohs+T6gGSyslrwc9hyd6QO9tuqPy5ai6smfD2nsEpCPxtNhl8InWduo6FiAE
 NKVkjC2p+Zgp7HoRQKobzlEOESc+JKE3fH80/PJEGoX61aGLmccVlQHhg76ZqJ0W5ZoDYsPfOM4
 h3WGSblbPBernVnwhWueF9I7Db4jr5iqNMce80Kf5hkc1c18m/FuAdkCrxR17JehC/N8uOFoZqU
 dl6MASidGC7ndSdBLWg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX0j9J6mqq6zaq
 ihjjG9R/TUmXObqLHOQSWs7m3o8FHfYSpnpyK0FBTgrR2FGTweDsBb8K+Jx/iyptluMdSHIEIeP
 jckhGPwOGUMeLmFCiOvnlD51LGIU8fU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/9/26 7:38 PM, Bjorn Andersson wrote:
> Commit 'c6c66aa3ef33 ("arm64: dts: qcom: sdm845-lg-judyln: Add display
> panel")' enabled the display subsystem and declared a panel for the LG
> G7 ThinQ. But DeviceTree binding and driver never made it in, so this
> commit has been a source of validation warnings, while not providing any
> display.
> 
> This reverts commit c6c66aa3ef33dc3076c6dac64003b29bd9515b58.
> 
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
