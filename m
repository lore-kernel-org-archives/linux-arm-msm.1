Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038727;
	b=JUJ2DXpoL1uLSLLDxMIl71nG2AmAmCtWZl8a9ud5Uc6SNsimScKxy9D+kax5GSAxLx2S
	 GZnbRL3LgMb6IKsQCCMx9ib3+nm7buXeQJJtJyi7wMwqA0TtdrfiY1K9/Sft95s7cmxph
	 VpvbrIoy18N4zL4Akh1JtRxvy+7WA22XowQ45PgUeSqHkvrhPU2xrffVV/pc2Z5KhJlHI
	 ESgKRE0JBjJr3z7WMhGenU9NP2jEXDW1gjERMQVoHJDDw4q9rITrVf6iWGjmd4yu3PCsj
	 yk9CIXYG/n60HgYWxI2wgUredko7g8ROoSykp8pv4T2BxiS9kKl1g2d2YLNxPHJUAgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=;
	b=lw2eMTkPGt4c4n/Q17FRgO8PULMXPais+i8RTrdrkk6UCQLAQH1lqT5PJjQqjECh8xtN
	 RuaamjvTiBvEmkM1lAuv/ZAH6QYcgtheRHjdIGsO4C1Ss99EUrU9w1lHmO8xlvMgQbFKc
	 SYk5/zV23dgeazKoKif0FveSk8qCKYtxTTCe3aIjMf0ter3vTyJpzDgnjAc0ggFW4kgnz
	 LtqhN0SWSWdKkQecdpREtFFv+bv0mgTr+qs2IMMFe1mNmTap39zBkXC3MnugXT1cAqdMa
	 TW9GRzXQF5DhK6Dk5RmVvbnRgScBQtjr+B+BJsOPcsdo0xPJ9Y7FWfpKHI5b3dRm0lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QQkps/TV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BOdJO7k/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBAD606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBAD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQkps/TV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BOdJO7k/
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Ur0Q576003
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:38:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=; b=QQkps/TVnWD9LsRN
	Lk1E4REb46sW/f4Y8oLckkhgmtXcSfQnS4KzeLJUYUGn17Uo5G2k7zoSNeFiEPcA
	fSPLPBoBrLVAZkAba9/MBPFOZhDlDwx0QvHVLUhxWEwp69CkCISo+5BD1yCYvSbS
	bU/m26dJ1D4bBsincxopP+o5UART4CwdC4ObahvtRj0WhH/KeEWRG0IcvT9AkZeI
	hRR9D15rPE4ZzZWI0uwvNCdTpHo9CIx+NzS3YRxbCwzH3eNsGgMCshJnSNbsO3on
	8Igpxo6pGZtkXKa2lZI2V865/BUlBcGVSfJBjzi5IP/EAVqdIBI6sC3O649T939t
	Yh6JsQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrh1yk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:38:45 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23544011cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038725; x=1796643525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=;
        b=BOdJO7k/yELmJkyN1bPrXnJn7YJouv1R38Rk95pLWIU70CvVC5Y0owqScmqf3b6RNZ
         qIoga528JahtwdVzNcUKei6Ki4vGHjSqPbY5L7xotqK9LNlcv2WoAdJyG7DC4dXcdDG9
         ldq+f8MPoj+qI9r/DJ1RV7j0qSVD+hzo70g8SzYKG7Ml+QBe5m9LYmE+oU+ZsWIIds4b
         s5AGnFz9uzMIAIyFTXyL4sVTdKc29/cPAYu3z1yDTbJDCPSUDpoyl0UjANmuEmIK6f/X
         OSn6MVYiT+6f290OtLAevrDBPYjX0P/1fxExR6BhcoeJZwr2GyI4T0Gc85/zoTUedngp
         7TTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038725; x=1796643525;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJCzfVTmEXlEVCx/RCB/PbGYekgcw9MzhJMBqbEpZtg=;
        b=BWPHkl4CWaT3qMiSEKEOyvNpkcMejSpJnqWHfQbINFYiuoBzZ93t2vKP7TQZcsl/si
         Gu0ltYllqfwypWwgRLHTnt9gAYVYBMcJIPlVN6op0Li2TZfUZgxCDpNuIxCEr9iNqOe8
         mIyQ5OCJn44e4CkWo72sHHh/Qs8ZXL6/isqtfOEMqVo/90tGUqhF6BB1R0aoE8/7qVIE
         rZNEwF/+GGW9DqPc9GkceEO9w8zDxBzXaDXAbWxU5SKIkpk2SwzjaSiRYHuZOCJ5Gfhi
         pWszHAGHOlpk88BEWQa92v797DgJFJD5OEhynZK4tYd5G0WK0bKOzjaSG12+Sw/vhg0x
         C6fg==
X-Gm-Message-State: APuU4Z/CPsZPI2a+o1ZMrA2SU/Of4Gmp/zF8Bw2TEeJ8wsxJydzspAKs
	fz0zlvscVqgQmDQarRyl4fUkrlz286Li3iz1zdhQ+BFy84jTf/QVBKCC0u9S2vnYeFDj40dyfSo
	kGik/SREszuo3kqC2wAIzpBTNtyI2TkA6HfVlVn4xF8ONPrOL2rLNkMdkXvMxgETVJy6z
X-Gm-Gg: AZFdTZcksp7GESYwduqmeZpXPJzLUliiP0AMB52kn5PGHINnEWFX+VXvLN7FkF1o47l
	3V39sx03tNJWOAh9F19NyNp6TIGw6x0ve971wdBYytz849xWmV5jXuBviUOaJ9sRD0pcdnQQOpA
	VsQgGGrN/CeSuXP7UmAA/wBWqJPLnUk8vXWjHMUYFMWEM3/ZTsT+al/DDCDKS+2SCKkcCdPbLqF
	nN6owICkMb8Cc4woAaMBONbXCrZP2OtLfO7D+y6VY6CTAum4RWMTsWSSy3CRgI2NUzeRZFBpHMu
	ysTcLHrgs//jlXNOU4EXTYPCLa3Xoofhkr6ICsLTVqa7FbixYHjpfztIQB3x89TFx5fNdB3JLan
	F5nBuhESUdGTog5dNMywcHaplaHCmc92N4ek6st/4fR/XUHAYZKeeORgm8ndYUge2ucijld0=
X-Received: by 2002:a05:622a:22ca:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55d768889bdmr551503571cf.1.1796038724796;
        Mon, 30 Nov 2026 03:38:44 -0800 (PST)
X-Received: by 2002:a05:622a:22ca:20b0:55d:3123:cc62 with SMTP id d75a77b69052e-55d768889bdmr551503171cf.1.1796038724342;
        Mon, 30 Nov 2026 03:38:44 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1131136266b.81.2026.11.30.03.38.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:38:43 -0800 (PST)
Message-ID: <a9e9895e-0f70-4371-a4cc-09013ce5b6c0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:38:41 +0100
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
Subject: Re: [PATCH v3 0/7] arm64: dts: qcom: lemans-draco-evk: Add display
 panel overlays
To: Mohit Dsor <mohit.dsor@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Anand Tiwari <anand.tiwari@oss.qualcomm.com>
References: <20261126-draco-evk-display-v3-0-6864d09e916f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-draco-evk-display-v3-0-6864d09e916f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX0TiqCQrqpXqJ
 bU5mSlGmbgxNMbkMAdv+ljEEiTYXL4AzEstXVN4EpjP9OkJe29WC4tlgpjD0em96eyG9nqZcxS+
 5nz/QJUjXAJzPRtOC0CdkYGC8UyOjkHaC4faEoEmSpm3kzR/9DAUZ1V6QTt+TzIvqC/qt401D58
 EgUDXr0GIbQpRM/GEepPqYvElgVYjLbR4XeIaz/YqYjJD1GjIhCRfvOfbl4WsNWTEiq7x/TqKVh
 qU4keVgxsJTmWn2nda7+lu4BPtNGrVam9NA0qD96487sFSX6kLn4KGaTtQ1w3b03pmWRh3f89dk
 3PpiTbF3voVcsAcICQzl0648TRspHjlCNe86UC3W1zEFYwGEwFOnZvQDJ+PtFNdRjqzjvMueLk4
 vAAm1Zw7nLDI6T4GsK3pL4MzJzWAmiC5Rayx6LV3TdSLTMW6sq9fRMqdIY7IerCv2pOXCYtKEaj
 8ynrVEmxtivd+aXG13g==
X-Proofpoint-ORIG-GUID: HcYq1r9huXEH2lXmg3luhEnO878o197w
X-Proofpoint-GUID: HcYq1r9huXEH2lXmg3luhEnO878o197w
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d6045 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vUCnnoZqDB26peMukKcA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfXxLqZWvpz9Wqk
 q0LNGm6XYGqzjO5pN2XgTrFtDCLcKRaPIMk120v9F9FHSMGt10SEDUBcG43Ih+D/HvCCA9OTuo5
 BpbviCFv0C6P3j9Z+tW5desOc/v88SQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300046

On 11/26/26 9:32 AM, Mohit Dsor wrote:
> The Qualcomm SA8775P/QCS9100 (LeMans) SoC card is mounted on the
> Draco EVK carrier card. The DSI0 interface from the SoC card is
> routed to either the 22-pin DSI connector on the carrier card named
> JDISP1 DSI0 or to the DSI0_B2B connector, through a MUX which can
> be selected by a hardware DIP switch. There are multiple daughter
> cards designed that can be connected to this B2B connector.
> 
> The below B2B display interface is enabled by default in the base DTB:
>   - DSI-to-HDMI using the LT9611UXD daughter card
> 
> The following overlay DTs are added for additional display
> configurations:
>   - lemans-draco-evk-dlc0697-dsi: DLC DLC0697 DSI panel with DLC
>     daughter card
>   - lemans-draco-evk-raspberrypi-dsi-7inch: Raspberry Pi 7-inch DSI
>     panel with touch via the 22-pin DSI connector
>   - lemans-draco-evk-waveshare-dsi-8inch: Waveshare 8-inch DSI panel
>     with touch via the 22-pin DSI connector
>   - lemans-draco-evk-lvds-auo,g133han01: AUO G133HAN01 LVDS panel
>     with LVDS daughter card
> 
> These overlays are applied on top of the lemans-draco-evk base DTB.
> 
> Changes in v3:
> - Fix node sequence order in lemans-draco-evk.dts: sort i2c1 alias
>   alphabetically, place HDMI connector and bridge regulator nodes in
>   correct order, and move &mdss0_dsi0/out/phy nodes to their
>   alphabetical position (after &mdss0_dp1_phy)
> - Link to v2: https://lore.kernel.org/all/20261126-draco-evk-display-v2-0-95395c5ee387@oss.qualcomm.com/

Please hold off resending this until the base DT for this board is
merged. We can't really do anything beforehand.

Help your colleagues by reviewing their changes and/or leaving
tested-by changes on their patches

Konrad
