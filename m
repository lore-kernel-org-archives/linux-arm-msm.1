Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045474;
	b=QAkk1otQLIAf4YkU10X7t8d8XRvid2m/OFn72wvwKHDPQY9urycQ2ibKR7ipkVDk+R4g
	 +0O3dJB+XtbnmS3LjoqUMqJY48qahmYAB/0sYXeMDQodu8jGJbdHO9xwFf7Nf2h75n0gR
	 6kC6l0ik/vSFvC9xTT1PwTii73SciKwYdSAMOWjm9gXCph+vVDh3GZPWvIPyP8dIXejb7
	 H42YebHEjLnhS/fuy9XO1Lzh97Rd4DwC3V2JYSGuNCFVvdtMWzht782bDvYAJ1x4shitK
	 XrYwTnfq3bg+QheFGXiV2dB7LX7J9zmrTlHFfBFe3iskJdZ0yNVFk+xlyE1XNHKcQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=;
	b=2NL2y0o0ihFaDeG1SwiXjEZMjPsrb0uD5vaCQtvFIjYXoOmQQ+FxB0LJaHnNieqKPk0G
	 AmhjVvMyst/A9sdyWPtydO0ppgqUY77vqlLWWk5dU5nZRdEwP/nGWAbLSMUM5P2ychbgW
	 nNCZV+Opx+i7L/6VDBblAv5wATmy4oUHRZU9h601rvu75moss+Nk00L4o+/MO8y9ht+Rh
	 B1tj7i9RPyTzbvi5+KANMTxKNPpFIdTj0pI3Dii2uhvywf6CxZ9LPjsc7AC7NfnIjgRyb
	 4WTLrJHUSBXlvfjpPW3otM8wTBKQZkPFHsduR8dDQII1idVVa+WDmep0NcWogC0SqhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cGxXiBqg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TfA5rp0I;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A695606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A695606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cGxXiBqg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TfA5rp0I
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Vc61058028
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:31:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=; b=cGxXiBqgUY5P+iei
	0yMU8OhidPZiHWZpTJ1kbwHcLwPtupiy+/retAHP6sSIsNDsei5ltTioBuWAexuR
	WUNf+Gdsz/YHM17F7qKLf7syxzQFpayu9iVXmASV2XmtKHiNNBPW45BUkQZoVZxZ
	XFh06SIuOAuHOAbL7SKW5wJu48MKbOemZ2jW+4DngozIeKiEpk3H6V5vVEVeo0u9
	OhZbajFyorbh9KVF6xbjZYzjxDoAL0GVRtxlCNAdEMWPHcDu4dZ37YxkMuK7ZGAd
	vzmrkSTwRwjEBLC5FxzZJVhl1m6ZtR2Ajn2M3ZPkAq8k+QFlXzrFMR9/1YznT91E
	iGAeLw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhety-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:31:13 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b55f4f3bb8so6299642c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045473; x=1796650273; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=;
        b=TfA5rp0I4OJzLj5IAw3/4kkyosCbdeeUtdExvt0H9VK8l6v2W0CK7EqrP/Bhit5iKy
         HinYIKyDUghpG2rH8tFNfYe3m8eR/yF8Wv7YoO60chCJtsoKvvHLJgCGVwdCIKdy2jPD
         NVq3ak4/VfhmGlKDj3PGsUHjfhCnfnQ7CoKlm9tVOY9qiBldyd0WmhUrFVr67FFSSiFp
         eIb4GO/aIzO7MKrYNTSzydaT3zJIIWmCePEqbiILmsVhLkiCmJwy/1WNdI+7PVQpIf+E
         m6SHtV3L69rBrEXiXfXglQ+cCJrzG8yV7UFN1wHpNNykWigRNQNyqDLxedWoeiv2MUxN
         q92A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045473; x=1796650273;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mKpkOj6CfwggA6u0Hhqu5/oA1i2ALEPoxS9xRsVbDnk=;
        b=yzZRfPpNnNAppnsk0wJHxwd7wiUqIjPY/PZMkJmcWcYmiI3iSxLnyZbfOxpNxoxJIv
         /9hcFxHwM3FDjXNxK/rnd+1JefPmAD901sOFOYfaogk9EX2aJ09UEzr2uBvH1F0mFJVU
         G8eUAFJHeqj/DqsZnqefASZ2nmSR522KbcLuJX5514uiOE9mApQbRiNwXZ8oqhbuvFZJ
         tvNFGkDVndjYKJMMutsdiYGn9ToQf8Dg/Ogp1MZCaJxhEvUQy74Ny8YXcp6Siscp27VK
         Jr/+UX21fgaPPxt4HPaFepLJeFng3EC2x0lNoUHjFlAG9+OBqczDshO5qnGjffpAlg6J
         njGg==
X-Forwarded-Encrypted: i=1; AL+hErFTSN4jBbe5kXkItwf+acHCKVBm7QCyLj/LByRKR0HZkYB2da8Z155zhOdcRvfFzkoJoulmGVyrH8QCEk6K@vger.kernel.org
X-Gm-Message-State: APuU4Z+ctTBFqM2H3LK8qASoMjZs9wbIspsKRC0SfPxfH/uc8LbLwGnX
	JW3Mih/oS9LUVChj/kAu0n3EIO/BBz3boRv974+OZPs5oJ1aQ0Wf2wb7jTzks7EMAa+TbKTbsj9
	DyHV7mAlRUOdtpY6qcZFAEy6j+aq0LanpIMMb/8+2PmuQPXrO2oeNEnphXVp1jqOA2IeW
X-Gm-Gg: AZFdTZf2mJYc4bw1gbXawi6Zx49nIvFGBFnmG8sBDZP6fqJgzneVgTUqYAQCmSR1tk/
	scsE+0gRm/vp5OHI3s0VJEgQval8II/Mf+nYIFzGZLzxBGSiL7wRCgZ+zRy2y9Ewv3mEFaJ2EVt
	RmbqHWB7FehZRLaJUVQZhTM+wdsUbOsrGl3FQ9CGRDEbBGfT9astPFBMqyJ9SlWb9p1qET7GZpO
	HEXHOHtghmCtwjPTOCEjVkQhV90EBG5wKseWBA66XheY32Csyj99QShR4QflMsy7becgnDAXxC8
	hL5E+VSBoh2RLHcyLJ+OKCycufsQBdAt379DiHCDos+0iJ/AUrTxQhSDiTSE4cFG3mix+5ndsL5
	LtRlS6JXf69mlHsGNQW01f6dVOtXcHMDTSQTWGu1G7i2oKv1MySOXiHrfLbR0ibcWJ1L8BTQCBB
	YPt4asl+AcQvvQqvM0
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr32213285c88.40.1796045472625;
        Mon, 30 Nov 2026 05:31:12 -0800 (PST)
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr32213249c88.40.1796045472085;
        Mon, 30 Nov 2026 05:31:12 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm24603797eec.12.2026.11.30.05.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:31:11 -0800 (PST)
Date: Mon, 30 Nov 2026 21:31:06 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Message-ID: <aw16mqEn9dY5iDkn@QCOM-aGQu4IUr3Y>
References: <20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX6E7vgvF88w6G
 cA4CgqAGp0QOR6+6knWhD5isa1bSV5j0J4/yH6a/8db0rRDYw9vVhnOItbBiH66MIiOIxygtrkg
 rVC/cvUQRHu6xPkz2n1NINUMb/3JktfVOnsiWNxUJMAzSv3Jlvc7geClgWkhuwJ9v9N/p9Nbbmd
 PhgJZqj3qjxs1pei3qD6PBTtPs5i0YpABBZwY30dAaxwrwOPy0si/Sx4hsA/R8P5vzPnDXnjWSE
 QNneN7InUtgNCE8zMpM12xGiynaqR4Q+tw1trFeWJVtYcxO1PE/R4S7J1LCn2snB96ik9bKQtnq
 svZizUJVcb0Upzb5GyNzs0ReijNbKAvnr1W+488V3GYPWJgOI51uYKF60sCKjliXwNiimi79QU8
 CqJiD/H3HeExOODyZcJB/ehKjJ5wByvuAJgrvIGO+FIRV839goI+h6Zh2IY1WQVGjvflYVDBjCC
 03Y/zC92BBDz2BtYN1w==
X-Proofpoint-ORIG-GUID: -vmPGclcw0_CuIG07T0kGHXm9olpIxzd
X-Proofpoint-GUID: -vmPGclcw0_CuIG07T0kGHXm9olpIxzd
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d7aa1 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=beWs7uoau_HqPHECEroA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX3cu3sTBeDuty
 HUQW7Squje746D91NA8lTjZqRSzqmKbejR4qu+4HC7qsURGf9Zqu8hkdiKdLPjWEjqI7Qi4QCWl
 C5Y7lfwhxQZ1nel9hrSAbWBYW2+L5OY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053

On Wed, Nov 11, 2026 at 12:19:38PM +0800, Shawn Guo wrote:
> This series adds the CoreSight trace topology for the Qualcomm Nord SoC.
> 
> Changes for v3:
> - Rebase on next-20261110
> - Drop RFC tag as dependencies are cleared
> - Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Ignore this version please. The dependent changes got dropped from
linux-next. I will have to send v4 as RFC again.

Shawn

> 
> Changes for v2:
> - Tag the series with RFC due to dependencies
> - Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
> - Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
> - Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/
> 
> Jie Gan (2):
>   dt-bindings: arm: qcom,coresight-ctcu: add Nord
>   arm64: dts: qcom: nord: add CoreSight debug nodes
> 
>  .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
>  arch/arm64/boot/dts/qcom/nord.dtsi            | 3088 +++++++++++++++++
>  2 files changed, 3089 insertions(+)
> 
> -- 
> 2.43.0
> 
