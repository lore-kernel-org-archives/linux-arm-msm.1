Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335279;
	b=EdakwitOrQmtH38SASfy6mNhR+MPJowBDV/jwOaq9jtpm+Lj5uSf9fHeAVNNTmIM5yfE
	 y8s6Z58gIPNxr+fTDbO+YU/CY2GHLA6sEvMniC76cZZrs1v2s5llPFdEHoC1Bvt9qVbaG
	 5sIfbG1AO3yUzKZGnCCe06/pfoYR9bGU/f6RYnmimmzkqn1FMd6eSzOE5flm8PJUnWMgd
	 U/7FmcrgYSrUTlzONMuA2Lz4iyipahe4MamwCMS/9JOPx1EhP7GcA9Z1pdPSzOt3SAzjY
	 R7SbGnBwZV0+xH9rwjM41lBxhJIYHCxVrA5MQO+J2BGgEb1hpTZOExcP9MSvWHwACow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
	b=AZuA4bNF2TWdqDjTMMRVg/A+Lo+jc56zWkt0yJE+5qx1N56YZHwUiX93CikQmw2jKaco
	 6+vaSVLh3XpdMgSptcw9OGXxZjretgp2s6Lp8PXcSQQlOvizccyNHXa1F5Y2xu0ktso/7
	 UEdJH/ES0OrAQZ0uzO6KMN2CjTrSpDYqBYkSCEhPY94uR1GJAw8cJ3hv5XmKOlx+gcllr
	 NO0b6GYHFBLibQeh74YK7W1W0hAvj9RPN6roEPxciP+affGIt6PhJRynq9A5nqZ6Qsnig
	 TdTgqRqeChuZz9iYx+tWEvDBdJcCzf7t/6IxXLaFhaKRaBFcKDmQiYOV/FFib0Hyr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8XXg3FM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gD/k9t4N";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4BA606A329
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4BA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K8XXg3FM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gD/k9t4N
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8kTQU4125708
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:47:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IXhHB7F9hdaW9a2JUpwc5NUa
	VQ9S+uopSAL/kaWu8fE=; b=K8XXg3FM4fE1ia4Ak0n2nggeF7bwXsxQny0cCWiB
	EwOflH3YiK9hTGANEQrztfsG7qRTxD3gqAB1Kv7xlhlExQk7eF83qwL0vt0Zm3Pi
	pgAx/Io//aYrQ37OkiBlR29yZzEXcPbyhzbe8biGD5861CBccFwgSfJtNpnBQHw8
	S4RSpUjAzDPki5+mWfoOvgN5yJduAI4dEZt6t4i53AVEzNWf3w5hEvwTONS4ddW0
	q/0uki9pyaAW/cXk/XgrEQ3ATDjvYxzZs2kJP2YQcKzeSRcNO4+Ahq0JpVZZU6lk
	9MdE1tkU7JB6Ki0Fmlu8mUU8pICDJowM0BO7U77inmcVxA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2jkt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:47:58 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91256a7b7b3so7930956d6.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335277; x=1797940077; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
        b=gD/k9t4NZ1B0Ha3mu1y6va/HOZgNywyB4cQt98Vu2+shBdvcah5TgfTAb3Qmo4gMtz
         cPFxOMuqMVUXNA4vRI44gfj/diNhZj2aFUGE9Nsh0/GlFdYWGbKjrzn4nZuLPpa0y5Re
         Q3Mvku5wo5/TyFDjqlvKJB13tHQq/+uJJk8ziyQFe1h3NzHFpghX23eYLIuUV7UQrT2k
         Qrx9RqQJrxZ7UjzPkFbVmqW0336CzoyqQHqQzsyqpI4MLyZnqiN6NKoXvOud3PZVLBu+
         2gkn63Y33TauY6Ov2KCmVdde1ZJA6LnP7L9I5y8m0TLbBnqsdJARaSncS59VIXgH5SA2
         4sPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335277; x=1797940077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IXhHB7F9hdaW9a2JUpwc5NUaVQ9S+uopSAL/kaWu8fE=;
        b=FFFwkxhylBkxpgfm+Vc/Dke0ekb54ELNfihYZ3n7b5zhakeyMkrgZLo4gayWziIuwc
         he7hK7+DUZOylK0WJ6O93V2t6eI9f9tbo2ZHTlerA5jiowpcXSNopgtJcm4OCHyi0pv0
         dqOyR6q4jovpLoUH3pWGT3QEybZ9GnrCxU7VtYDa+ENzE7+oiunu2GM96IrBxRgN/VMr
         TmExWJmy8G1PEnrWwZBiyiofxPDSQcapJMsTNGifU2h3vGdYDPZLIwuga0NDs6HSEcRH
         guJBKpkM2dbiUB2p92Gq8StHL07LTTXQC2pJwk70BQfFGYRxJHHVVBCtZqBThmDdq4Wk
         1OrQ==
X-Forwarded-Encrypted: i=1; AL+hErFP7giWqSz8ZRSInzp7tGrAGbFBCh4QQsOQJo+/FtLvKMaC7VCTKSCCWBT877KCXdz0Cl8jJI3YSnnLrQLs@vger.kernel.org
X-Gm-Message-State: AB4q+uG3hud9UxQHBb5E0G/nm16CwmbpmQz3kfib/6oa13K+VOaGGrtp
	y+cSctU7bS99WMHUCwk7PF15F6eQcALUJL74BScdCHCVpZGgJVGuPe8hzp/JlAVV/bcWW1slz6n
	/AZCg69+FtdIKpJN9/Q/1xvjNmk/hxdHaBIlcZ7CLJ+28g1GZw7ysGOrnuk1d7kWD7OEe
X-Gm-Gg: AZFdTZdO+etKjUSYyYWhcrfadJBj6xkxcvESmgT61zv5zqU73aCRATC/DHftmO3byUn
	O9WxFL8olgSmADikjYYM/26bSmjLn1FkmyEISVeAWljVB3ccou8mz/ugXqTiaJVg8dsJNvgr0t2
	+AEL2V6q7qhzbkTNbrAfRx36XZPVqRZUAXzNmrruYDO0r3tj95idg0LptAM8qEsSvOekw9pIOC9
	Oa/phV3C+Hpc6k2VVVIKzA9oGW+HQYUNidef9YBACw7kreo5UnYgm5t37OH/lVPWZRO4+Q9QSbB
	1Bs4cxqw26FvUjdDw7pl0gGL53GH5/uaUN0fiu7XayKDMZrr/NiqkVaUlRoXRJRoqPLQ0UEHTDM
	2Vfwd89BvvsNA9LxUNZT6HQFmnsLxy1fhqWSmGucqd71CP46dVzgLTjozQQURNwpL+apI4Fx09w
	==
X-Received: by 2002:ac8:5e13:0:b0:55d:32ed:38be with SMTP id d75a77b69052e-55eab5aab78mr167612751cf.56.1797335277226;
        Tue, 15 Dec 2026 03:47:57 -0800 (PST)
X-Received: by 2002:ac8:5e13:0:b0:55d:32ed:38be with SMTP id d75a77b69052e-55eab5aab78mr167612141cf.56.1797335276434;
        Tue, 15 Dec 2026 03:47:56 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5807sm3330996f8f.22.2026.12.15.03.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:47:55 -0800 (PST)
Date: Tue, 15 Dec 2026 13:47:53 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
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
        Abel Vesa <abelvesa@kernel.org>, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
Message-ID: <dyhar67m7zriasguncxqk7bkye6so4tksqryzhbuve6snyslhf@effujdhz4ggg>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
 <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2128ee cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=PNVNQbLzPbY7xtuZYiAA:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: O-IX6b3b8P3VtfsJr-2TBVKOxCzVd6Li
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX4g7KkU4xIjJC
 tSM8G8UEebeWk6XMvwHN624BXMM9unXkKGR2uWcuQ9FQtkoRTaAsLtOSMH9RamnKfznnf3izDIt
 d2GRz+U2LiEibbViV+jQCDngu8YVjQDMWFQG/dX3tS4kAy6ITqz2ssfZsTOfkIDzx5KKARJZdvb
 FpsLmhRBPGGSj1gc80tW0VyuRZhpSMh0go6AdsTV3mxEwRQe2IXPWNed4MEAs2FbA3wGw8pEuE1
 cJ4wjfRF0HYu0AWWRsKZqs/T0s7zsLNekLTQPbXdYkGedGSGVRmqkYbckTdREzkkxMVza6N/Lhh
 FQ6a+K3rLUFwNuTUim0BLfoqfJ2I3gC1oL6x26+v6sOTexrDS0HxcJfA1zV2SlN9e90wVGREhzC
 RrkVtlffqBhAfPlayGUAld3+Q2Wd061LjjBqPk8HbFG+E8PJM5j0caqiDbfY7bX/k7SFMKPoLYm
 8Ngmm+yPRmqfdm2kFbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXzIaCb3BTK5/7
 leU5Nq929j7mo+8xFfLiNEirVBfoNPsJC7OiZi38dTOgEBxtP/mGcssk5dpfL2G4ja8QgOls+bS
 cc9mHci4yF5k1n8yzS4RYh+2gc2EpTo=
X-Proofpoint-ORIG-GUID: O-IX6b3b8P3VtfsJr-2TBVKOxCzVd6Li
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046

On 26-12-15 12:42:46, Nabige Aala wrote:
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

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
