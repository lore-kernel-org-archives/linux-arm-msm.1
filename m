Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338047;
	b=NuaXQf8ZrnhVdBO4NIbRHhtYKEdA3aPO6fc+SCuwx9CQQK9vwAzGYX8iKhh50BkOVupm
	 5cSLzvcsh0RW1NtmyxkeRtLgruxLsMh6rEQjs5yNt5OZzY4I6aMpEP7Eh0EW7VOjmlPMR
	 BViHwRI0Bt5cNrz9zg+TsEeSCtSsVaFPCP3KyzGrBkRK9rCxVp5mckIg9TzEUb102wqFR
	 p713bajorMdpViE0gsNxUoMUhxMpQpei0mq/EidOW312QVSE+Ay9fASfAYupxKOpcJ+Xo
	 LYEIOQF7PtUhrIoqA7cRph3YjAm8U4C5j5yfKBdUfVETL/28HFqO9wiDJLyuAU9QnQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
	b=nVhZPA7rOjEk6fWaSV6gCQbWGW5zW4cgDSvSZRVAXlFYFTELFJ+RSjntVH8SATFnPijj
	 o0nDLLmQLABxTBQW3kWCXnf0rc93Kd6QfhiAAl2tlrSXGIx5hNHsb5NPb2z6unYU2LoiV
	 UoFcjh65bL2iNWcBp0GpxUbFg3LJvWCemVovKoUBJaTeMR4E21PJWprAS1utT6tTO+4NB
	 ns1y7JcWc6rvlE/BX2ProD9RWFa8OUAonrsygkFxpTmTDuH+dweMpy8pLkFDp/2CSHO5U
	 94aPuYfEVw2Zmx5nB0sWOCrAgjM0rGWPDxFFpPNfLqFBDxlNhJG6GDdmke7JFU7O7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZUNDu9s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhHsQd8o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5740F606A329
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5740F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZUNDu9s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhHsQd8o
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCQnr33917746
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:34:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=; b=cZUNDu9sffzqukgz
	BdDHqVS8aViBtw7sMR7qc0qh3SChL6j/p7/rb3rdwZOtagOfDv44i96kSfpQabM2
	shgwSKEm0b+mQGCUx/O0XnxRUY5+jp7EuMYWMAerx4NmcXrttS7MSztz0v5sU2rE
	4rJT81FtulX/b2S/ebfMzP60pGh1NbJgA9tDFpizd8S1sIElXbKJ1mdMVuPKBLGH
	XaB75bErEOSRfMQrlTnwuFxKkI+FHxylKHfV6q1zLmJiTK9JZ5rhVfPOYk3nYXFP
	kt/uVHAbjkMdzYM8O+k3JcKYQ0haPzrjtJAZag04dg6UX6LN/J5sYH3KDWRxKYxO
	M6JpQQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsd3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:34:05 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so10366e0c.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338045; x=1797942845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
        b=GhHsQd8ogtwNhB0+g+Kob+lCPloeqwiBPjvBn/6DbthEs6mQLHZ48WZ9n0Y2egTyrI
         qGqxWca7bK6e38sqqFbPCXI+zlRxKKzLj1RGD/efBelMb49dB8QC2a+/+zXBlrL1cbwJ
         hAgs1/+Il42r/w2pb3WZdQWjtkQ3jfiUD6oldaDTv3QD8ke2sg9/JBq07nIL9XfdlUw9
         vjWNV3KXtRVSVawfF4L14Y4oZfH5Q36f2dgjPpdVHvFoGpo1sP732HEstb6I9jleLHcx
         kD1AO8sP72ZS+YjqWEOIVVxK0RF4/fIsFyyrExS/8kPMvjUAzrzVlh0pC8d0VM/pOPll
         ptsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338045; x=1797942845;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
        b=zDZI5geUikkoQ2lL9UdDI3VRUEVO72HQOdadV5vVcNMmv/rrK9DhKwK9iP70gUEDqy
         uuG4kPm59lzqU423TRGQqFzGK6eK9P2qc8BYyNxfANg5u4f11gLYUycgeut0IeDnpJCa
         4aKQCtE7W6TmmBPGT0Y5SMClxGFZIZ//lUztcXMIIpfbAZt8v9XMerY6Tgyxvw0H2z16
         2dRXmNidqDaCinXFseRpx6bc3WH71oCo2YKwYLPuUjORuhka0512QHlw18t+EHEsyIgO
         0mQi3aV93InQKDuED3Dt188h8kaHEtYIxdGniE7c9kV3d27MLMV3CUCRZEqaxfkz6A6e
         S1OQ==
X-Forwarded-Encrypted: i=1; AL+hErG1R5VbDtFx++uyOxmcVs2uMK9pnq/ssuFj9FPGiblHo0tFDjutP7VfkkWgFpEZY5lzrvhh6iTVrlsDvaud@vger.kernel.org
X-Gm-Message-State: AB4q+uErMIlh6SwiJgGsXyIxDqTOXxy3neEkOo7vy7Zp6rmI9N7tPcBY
	ILs9+JLGjdRUm0g157ON50usLryKm3ppCHvkTsDBlktLcScLpl0AwvekU5ipD4w4rel/I7m2lNV
	XOgnMwpJ/f5bmK1bBh0MtBrW4o12MXLdMHUTy7AyevBhgx4KIt14QQhVbj5f/ScEUwg3K
X-Gm-Gg: AZFdTZfXX7ad+/p92lEFhnCc5oHbvmBIK7Hm7yr3dHZX00jkR2G6QhtTOiR5Z3fnQ/N
	KWVUAx2ELIYgWnX/9NslZCAFanxSU2ZKt3VfGZRnvixBB7quNNzKAi36G5sfsykOaHrnon9hCCL
	bSVWXDVVH7GV5cuno5kbQAGoiu6A73bYg9oTD+9h7AGsbyrkP3SThbnJLCoSSGoHw+b2EzYiLac
	nHHCY1dWNxctMJTk3bu99h/0bLbu6UBsqejfnlZb2XrasFqpacAenA4kPmOR63r54D8FXf9zLpW
	BZSYu7MhaOJt+vq13m1ucq0pI0JYoIj/SuSPMzeDiPP/GalAL4eQwuAPEPMClGqnuF7VgKsJo61
	9RcjtkZcH+DIsX9rR77InugngxLoPcP4faHl491f8Mh9jWb2KoeP4kK3WsUiWlPildV+uQSg=
X-Received: by 2002:a05:6122:6857:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1a182e933mr564690e0c.5.1797338044752;
        Tue, 15 Dec 2026 04:34:04 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1a182e933mr564661e0c.5.1797338044324;
        Tue, 15 Dec 2026 04:34:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d478esm53346366b.79.2026.12.15.04.33.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:34:02 -0800 (PST)
Message-ID: <58abd2e7-8e0f-4726-8005-2de95cdf8006@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:33:58 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
To: Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
 <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: IEjX-CxmdK5j8n72fvj47fCtYno9Yv2Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX1GxmZUhS21K7
 91GQL9orhlLPezsjSEMjdmByI9L8iKbiuB18+Sh9lnZkbmMCt5EoXyowlE8rhI5rgY86ET4gHiF
 SfolPxOdcvt5eRpUHdcaGvX82j9DUwM=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2133bd cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=c2b1m3NVJlNk683j4LYA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXwNTC6vdHUgSv
 k/IwZaF3l8/Ok0Yq6Djbt4tfalMSfK3NGnXRoo2CAZD3VPFJ+CGOYIjziTSpKNBk3lugxp6Ck31
 oTc/8M0a2cXzLIYsJlW/Wuet0cA4RZQPMtDSozIW7NzB5jhogIhTi0m2ysnBQYWzbB3uiLJysVR
 o/YSOfQUf8WrNj/EH+AWGqHudrMX0kGDAtepHWM/j6RGEc5dDRTMOCg+S/LG7EH1RliFR5F5HIL
 PWfKQTPVK2qagIkTJc4q/y2s+GxKaLXzRQUzgXsSUK/tzZXKEqrnI7Z22ZI8am7cYmplKBz+LTR
 NdXkoH2BV6fG7aoYXZdEoT4M210/EaL8kPPR3W5op37jUelFmV79p+P7Hi9D+WU5PuS0+QY9lSj
 ZhmLAVfCi0YA02JWJrdjSM26DZcbVfg3ZSe0+9AvUDUW4R8277K/JXXT6di2AvfPdwdg98uhO5T
 SmaWANamkVZF9CrQgjg==
X-Proofpoint-ORIG-GUID: IEjX-CxmdK5j8n72fvj47fCtYno9Yv2Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 12/15/26 8:12 AM, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
> their shared glymur-crd.dtsi.
> 
> Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
> PS195 GPIO11 is pulled high on this board, selecting I2C slave address
> 0x48. Add the three HDMI power supplies with their regulator-enable
> GPIOs and pinctrl states.
> 
> Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
> PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
> connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 147 +++++++++++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/glymur.dtsi     |   6 ++

There are both 2USB+HDMI and 3USB variants in the wild..
I'm debating whether we should go with a DTBO or a full
matrix of [glymur, mahua, kalambo] x [sip, cob] x [hdmi, nohdmi]
DTBs.. anyone, opinions?

Konrad
