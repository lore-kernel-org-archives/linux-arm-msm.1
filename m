Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999808;
	b=wCSRKOV91u24WWSSrVCANYpoOOLzwxAeJdvgLw7hNbFHRc6R9WGzRlcEQo7qnvGorbHR
	 LYRsoGb09BupNUvx3gZJBx9VvgaD/0ZQbY5JAd+CHJiRH2+JztIHv8T1eWWRwLlRJbo3k
	 KfQwFEWPEd5I9G5Vi+FyleRJvPiemwMKRTDAE7AtqBmuytz0BWIE4T45tAL794bqUfiwx
	 LA0C/NORKMaesrClykknEej0REY3DbQ810k6eQk27cxgUXgwoPbRqRp/gYX8o0y40djWo
	 IKUn6Y4KyQNGhLr2mnrR1+AFYlUvxNq3j5HLTR1iJluIWHv09WqI2WrPWY2IhAGQv3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
	b=crSGfCl7J9eIyEQG1IjeiJes2DLqcSINSmfOecOKtKeQ8EcILdz7D9NdRD6dYnttBGXj
	 Qum7DW8Ccm8vxoB5HyLmVrD8/ltGM8jD2tg2wh+IVATfu3uDiRFN5m6Ysqh7vs2ZqLX2C
	 /vX8cFWIYofN6pwZlVLKL7s9nLdpV9mFgKmBcJkHe6FU7rH5JrXcMdcLftmUqGZlWMaeT
	 ebzmEZCUKCfvYjpZGNfy55kgzfBHD9Dltf+dymqUN8hxKd/RU0hgmkfnn4mx5dFUNWkN2
	 rOEFre41w9Z1/ELqW5X6FIA3xRbH3X7NJEJftwMJbVZ7Q1f0Bw23ojYRyeG+sMnTpjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ABotxO/f";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlkkVZSK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEA3606A33C
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEA3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ABotxO/f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlkkVZSK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p37V130675
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:36:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=q/jpkDCM/yz
	rZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=; b=ABotxO/feqFUjiMZjGd8vbBZDgx
	MMYLVBuliClYtJHxUVPSy7r4a3x54wnREKqOZ6DnRriiBoohgjcqNU9EXmX/7wBK
	5GYvxJL5fZONpq9RbEjcIe/6wPAj8P0/wl15ThhMI++NsqzyC1yjvB7bOh3ccMhS
	ERBWwRDaxI5lyMlqIhxTFfuMsRbCyIvbN2C/z32jpFBvqFjj0kbEP5X2d2UAzvCQ
	0FssGSwmvqVjh7k7OInY4lb9VHAv1/1dpl3YZuqIEnpgWWH5TrH9vITvJrbY0V9X
	g3YSjdwP+IWU6IAF7bABRoIyT0Dn2jxH33gDD4/gcg78O/CeAmlFVyISh3Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hnm2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:36:47 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e2a69fd42so16172741cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999806; x=1797604606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
        b=VlkkVZSKnA1Wb2TKaojCgZhtM5QKH3EDsK6JpYKeT1ocMBmmFyOdCqKwAsTMv+gRqf
         9geB8UIXfODXdx4m6BcyYSQt2R42+aUf3dr28d47AR67OR6DvXpK3VMKuhTMRZvmiucM
         h8Es0TopNLdblclgE2FqA/sU55dpdEWaEYO1gFGvXwtvGgtALqAQ4oQMbWa0qAyXmBx9
         FNxPza/dESNsqTsJ0JsXTyCcFPEclq0hZ1O6taOtSGpXyritgs8yEhhoOYC4K0YnX9hZ
         WThw7WbWLpyJkFzHipxgWDjJoPhfRJ/NQ+I4DZs0w0VtfWC26UNPf3COqC3uq5eKwjqF
         1RSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999806; x=1797604606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
        b=DEAKOHO4+q/GdTA+WcNUQoQjr7UNUYK6yzqR8cxJ9keqbaKX0FbV03PjW2etPLAb7i
         sfrEP8QTrN4I3RclQ8uUIZ9If/iJ0OkO+WNdcW1QGJTACL98fFouf9SadqHE6ImJxeAE
         /Jt1RqY5IasdtudSaBWO2+5qpJjc1+xdatyyGd5S401aTRtHjLipbDKRDlQ9ZFM5FuPg
         dzcum8HzIarU7F2pl1VBL8rmidx7mMsOaUAxTGzjVQraspOQc6X+ohALuZkCN6UH09cx
         TvblThoqfJAutfE5L89yjVhNNReEJwWlZ4XAVEJOnwhUX1DGGpm7+4zbD8w9Pq+5UB+N
         cKMg==
X-Gm-Message-State: APuU4Z93dX7yJa9lGfOlA/65dTkcGR/0zjusP64zI3opsq9YLwDYm/Pa
	USqkxiJ9Swh7pDn8ToCAKEBUyVWkAqhQ61+6sQKadrFp3Z0p3/OP21foUmBXLqJd+zg9uhHxtow
	N14GuqAA93tcgNBFD8lvDrnBCGyU+2e/ftHkp15iPzLTZVpJ9AYly8DLIwu9BuvGjK7PL
X-Gm-Gg: AZFdTZcxdOAWb+7bIcCZsKZYszP82dxxzSqCPgBgzJs0XaEWEwop1e5thwNQLSvuwBD
	Duv6VJMQwmVdN+Y/ymzDnBy+bGUQvnFydctaia0UQvbnYQjq2/JbNfeQ/yBbjUBGnWOTis2d+Ht
	bEipacPeUS2T7GTI7wZ3gSXh8e8gJVxUdg0jVRH0zKMDJGDa2rtiE6zORYirZuRKT6DP5++nPDN
	qN/HwVTn7eSBrRrcln1wZy86LO017RkSyACKA+xzYqSweeMRHbHOO6rHh9dJBWcCt3Pqh+aJgYv
	HAV2yDgZ/tc5BODKt93SOuRQ3Ea8KNFZGVCrY7HV892ImGa68chj05KlzWiZGTlWjIYWsaZfXy7
	ULXiWYlOT/kuaMe+oNN8fzCsgIB7Lc1VqThLwMaSk5UTtQnaqjb4lRI/lDt1YY5hJ8TD/WUKtCc
	UvmYw7mXR4yider4ZnK3rAijIzj9clkP1xwpiNfzsEO5mjLH/UVOZOIWo=
X-Received: by 2002:ac8:5d90:0:b0:536:6f7d:1144 with SMTP id d75a77b69052e-55e991bfba3mr48434501cf.19.1796999806373;
        Fri, 11 Dec 2026 06:36:46 -0800 (PST)
X-Received: by 2002:ac8:5d90:0:b0:536:6f7d:1144 with SMTP id d75a77b69052e-55e991bfba3mr48434171cf.19.1796999805884;
        Fri, 11 Dec 2026 06:36:45 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a675cbsm568199e87.82.2026.12.11.06.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:36:44 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: firmware: Add Seca SCM compatible
Date: Fri, 11 Dec 2026 20:06:35 +0530
Message-ID: <20261211143635.1246556-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com>
References: <80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX7NF4PfJYmGkq
 XKRflANgwgXrqBr+I7hHNcEavNLyXm/xFv7PNXmMAU83SVZxPcFszQ0oEVfNIy/r0rzD1UucIMZ
 9NyG4GI7RLLBMDZXdJYtf12yaXzd2wahMMsztBpEsyD5tzSKK63B9SyAwbZHplLLCRjncblxhmt
 i6+BS2k5SwQTHiXiAYoI2Qafw94GxLO5omKh2xNUihaEgJF0wV8UDxrt35aU6RkTj6iKBvx+Hza
 +ckVa2bcvDTiSozDTMpw4kGAKLvPE1tUIqeEs/oh5bBtvxqdTvhoBJw9q7aZev7JgD4M6ez/y9s
 0Os4T8Vk2UM2jgv146aHf4YI/pxkzokD2ewmU1czZlucjEK1npXUgb/38gFXUXpSrzwK9wpxHeG
 IvHXmIbnU7H/DBY/WeP2GfZDHF4dZlinIJyxOOQP8yaaTRT3DI0XKl6GP6lCG0FdV7nBO0LGLTw
 y3XM6nhlnVVfeVYL9Qg==
X-Proofpoint-ORIG-GUID: VkFRdpcsaUuFvIN3rCD0zAm1PzIv7uwU
X-Proofpoint-GUID: VkFRdpcsaUuFvIN3rCD0zAm1PzIv7uwU
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c0a7f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=AkbIz93ZNI26Vmb_9L8A:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX6hQlU+i/NL9w
 vLi0BCQER8CUiLzw+TkgZnvZ8k7EAeE32AYWdPiDr7Rwo1YpPGtQiuGVxrHOjVggvxn9wBFU7+b
 KPEpHVx82w+0y3tces+U7A7xLvR/yws=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110058

Superseded by v3, please drop this one:
https://lore.kernel.org/r/cover.1796846406.git.yadu.mg@oss.qualcomm.com

Yadu
