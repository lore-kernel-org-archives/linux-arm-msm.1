Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429209;
	b=tuGEfvH3eBImBTIPBmw1AM2WyP1/8rMuKzSrU5+u86w3psv92X0S+MWN//VAU0RseSR6
	 baXlLDP8tjoxum4LnLrL4DyENhfrGdhtNuWwTxt21VkD68JSj40dWNqt+JaOs48htPtWz
	 AIVh8QSPOrBg0X6MYa4v/qm67oQ9XCcUviksceladjRXf2Lo1u/Yfrz3OG6304bPmt66L
	 hVtzr9+I0SHwXG1xY74Vsnrg2gmKi84zsoVV+OnSq6bJYLow8vwiguUsGQ87B4gEi2AV3
	 dH1LlT9m1PBKWsAnnnajbESOirfS1oRx2jdn/SLUgcLjEbE+tlom8pTUrBWCKw/R46Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AkyKYbw85kwrHVRiTlAWgVSaB3g9tCIIKigqAcYLtIQ=;
	b=HQaXVp6ShK6pOnrRdNH6aBaMl4MAhw4tqOq4yHlrzYs78Rg5e+oORTf/tO8syK4Fs60y
	 3F7znJVweBLhmWkVZet5Sz6BA0QRtijjUP8RAJ3JOAB0a6G3RiGPj3NxL8fsJ3SnMz3oE
	 vhJYexIOKna0CqGyqX8WKa1vpAUMw/tkZ8eIVOzUIGtSPQ+Oig4lAI46zM9PSGwnC8lJ6
	 gcEmsqPQqch+xB5vG6aaipGsRYw7XxB10HF3KdE/gLmTbbkAChe39TeUBRm8v7Gd32WbT
	 2msgAUPxyquTwnmUObfQoGuIprzWw9sR5fRDBEJIDs0bmkhl+4flT7LxWZBKXF19JAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=apWMT63R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PAr1cdBV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328F6606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=apWMT63R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PAr1cdBV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbNTQ2030870
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AkyKYbw85kwrHVRiTlAWgV
	SaB3g9tCIIKigqAcYLtIQ=; b=apWMT63Rq3x00HVZrrNB248i9P+pmGaCNr+/nz
	Ve7BKQH/2UQmf4ToZ1V178XWSP8Vg220j00Jg2VvEfJyWt9Uwj2BflsRl+0verNm
	xFJLF8YmEQ78l1s/CmA3eJNNM4zyiy4MguDFisU7OZGdIpqAg0B1Rm26Swe12q8o
	M7vZlf6PQ01FrsPJ5uEAbFfYfLeBdYOTEWExOLlhEDA8KGrkomaG2hQlbVppM3HZ
	NVjLv6pz8NknjFvszvXU0AP9dvYIxTuUkYjutf+EnosoBk//jaPzVPyMPmKfTQqg
	EZzTTz08wwD9kJEQbsjJKVBY3UsDZxO+JvU0TexWk4/qpkgw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjrbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:28 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55fc89a25dcso501331cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429206; x=1798034006; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AkyKYbw85kwrHVRiTlAWgVSaB3g9tCIIKigqAcYLtIQ=;
        b=PAr1cdBVJ5AMlcBkXPw2CAfG3t9BwnbbgUEOBbdPuTQli4E3ToxDLNh+GFAzkvwljJ
         6fT7a6i1DCCMbGwLc1KkDSV1nL9Z51j1Mss5ODMVbrUJnJgIkKPg/quUAI1/jgwr78GK
         EsTxHjMZOo0WLndBcOKlepdHHYBWdTYf1vvLr2AnZU/c18WKM5S7V6q5GpvwZIBBeP17
         KT2IYewoZ/aQtihiHCZNL2aLhkairffYmirrd9N48YVP4ZslM9sQOqceF+AN4j8jWsMP
         4/l/6+zIi9hLfwtelw9fbWsi07JWVlXYxkSVya8uDfVizD17JjwpViryntsbQBUVHGdA
         72xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429206; x=1798034006;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AkyKYbw85kwrHVRiTlAWgVSaB3g9tCIIKigqAcYLtIQ=;
        b=oGv6/3BVcXkDQV9o95OMLX7TUbHZ+dPHW5ClnXJP0ncldSq3J9KMNloMFyXfyMl7LT
         Zk65Q3bBBqkw9YGEHxNC93mvsB2t67dDWbiyZF4WxDkT/H8hwJSnLA9qqM1cNcVCbv30
         lOqR6rp/vYLGhPykfJvA9MB3o/7pyAmfDS8kfUXRDlD5zG5F3LHfATOjySzmtE4+h6Hx
         Ni6WNiqHy6ktREU8bkgkfgyj0IDhJNX2xUMVsaE/u1IinEVyTYBQveSqzKLPRkKnZeLq
         0sdRgNyeCoYax/8VFsI6QgKGD6GRTTESsB4X6JTh9tCivHhokj2bTld4r1i7Hs+hIiyx
         f8Vg==
X-Gm-Message-State: AB4q+uHR5OEc8FyWvUcJlLL6buYAbdpOBkzjC0z6L1Axo2a+LB29hOdi
	2MlxryVHzPNzhplUxAI3gckjKi3l7NG86Tv1vd+4fo76JBrLYw+m0zurfWsJiVHhccf+dDECO46
	3myKVnQBwF1YRwIDNl3msOAkWCUUnFVpgoVIbJMlWrXjXDg/Coc7KbSq221U+tpvqCJRy
X-Gm-Gg: AZFdTZdbRL9Xgd3ej9B2y71yfMQgeV2CisCw1KD63PLUCDW4LUkpamSEA+W17Q7nXMS
	Tu25GobPcJz0LpCugdy1DOAzSgnCV3meCTcDsvaFY73gut3mWqdjMaIIPc20Y5/yr3PNGrlS4ku
	gGb1XvQkEQrcx/Y0k3sgPiqoE6mwIhr5Zg+f6uT6YKyJsg68dXntHh8gLjUQiIkzK3UBlbsGUar
	wav4W1gjvaPZWeWhjLxoNT3cP8b8mKQFRCTWz6Px6EGrXJOcbwPmFV6bGWBnvNm9ZpOpsv0ZIYC
	Dzup5AaX3EoH7Eb/IDgdOAexqvj+ZxEb1xjQeY24xFsDWdlXMrb350jO6BQh/ugDgwVDYcC55LN
	cpPzYGdnmzqOIRYwKZDIc1HePqd6nG04voP+WVHR14H6AqA66hdHxiJgWzJLREnuc67Gxsj1QRt
	CBoYDHQZcluTHLABCDrSVrY+o0IgaLGiIseGAIyekG0zyYub++X1H8GH/nnGi9VzSlYUwZhqRfw
	w==
X-Received: by 2002:a05:622a:2292:b0:560:2a0d:8a28 with SMTP id d75a77b69052e-56048c79d60mr858551cf.2.1797429206167;
        Wed, 16 Dec 2026 05:53:26 -0800 (PST)
X-Received: by 2002:a05:622a:2292:b0:560:2a0d:8a28 with SMTP id d75a77b69052e-56048c79d60mr858091cf.2.1797429205492;
        Wed, 16 Dec 2026 05:53:25 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm110166285e9.7.2026.12.16.05.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:53:24 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v4 0/7] arm64: dts: qcom: Add the Qualcomm Seca SoC and
 Seca Ride board
Date: Wed, 16 Dec 2026 14:53:08 +0100
Message-Id: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMSXImsC/5WT3W7bMAyFXyXw9WRIFPUXFMPeY9iFRFOJgcVuL
 cdoUOTdJztd99NeNDcCKOB8R6R4XprCU8+l2e9emomXvvTjUAv8smvoGIcDi76rdQMSrFLgRGG
 KIsXCopuLiEAkc9bZS2iq5nHi3D9vvO8/bvXET+eKnW+XzSal8XTq5/1u4OdZbGhQZtWfuJS4m
 e53DzQuPLXKBevRorTtoZ/bS+zO7enwbSylfTrHnyuqrcfXd3LDyWg0BpXXRmbIEI0y9bGBgok
 JtecEUZrNAZR2EO50IBkTdUFrna1N5OM6IpsyVjsvPdugDeakXx1QAd7pkCpWG3JI3GHGYIJBS
 l0mR1kpZXPKTJDTq0Pt794pSdeBQZNMWr0gAEcdkJX1OiZNJjnjMgf83YOFex3+fGN9oNfyTvl
 tPSTcNq8fZp5oHAamun4LCCksOHJJEoGGz/LeNvmci3g8XsSihBLOaBfqeMmiuptUqPQbbkNhz
 C4llIQxfrpJZW6omcpEJGqSxBBPvBJljZqSlo3K2vkPiGvajn2Zx+myhXmBLW7/Tu8tt9vgUHc
 qVKD17N4RN+Ci/4Io/B+iKyRJlIF8NhbjB5Dr9foLpFncRWQEAAA=
X-Change-ID: 20261127-seca-base-dts-a2cc0ff3f802
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7250;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Vgh2DXZ2ZhBeAcOKDvKapN5fJqe3uAviKXQOd4e93fQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpfSZmOAqi/lWXtOZLsssk/hlvqco8LXLpgKi
 tOYKCeEtISJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKX0gAKCRAFnS7L/zaE
 wx2OD/0agaEWijM+FXJcBpH4hfXkxG70xsg44PZtasoshENrQboxCTyhxMTw9c+PnPug/aqUrWa
 PKs2B8P5adJsyJwv5nEZf7w3mGTCZrLE46Lpb1wM6FOq59hX0fOJ5MYHNtOepgffVLsVuLPQxkP
 HLHUOfOZ6KDQG4HAr8Vz4yolLvuu5uZEFqhf781hrw/UxNVG1YyndmQF3/ZH26bu9vE8a8IhIW8
 zjRXBv1YHf/y66/hKCvKfUSq/sBeLd6hnJto6Idv/DZ0rB3H8KA0oH1gfH3XiI7Zv85BtZcx1+N
 g5UoXHGJahgJrUIBwaZct+kOKuBEXGYop620l7g6isf1bWyL/QLs7f0S8IAkGK87/nIn+cEfUYR
 0MAuvWD4X1G4e8ZWOJKHMuH5dqH34kVy4+/X6MKCt1cD0X0mxoabi/PnQu2EEG3M73fJM+fYawc
 ZPyYzaxw8ASgIpJOHKaruzllUlhFpqgJ5584K0r5EFHw1+eRgl3p8xlheWnWG1xXykf2nevgBWl
 L4+vChsYK1c+zbCuDplztHME3B+5VjkRvVsdSTdvqjOmpSAT2cQmLXhaHZTq3oCErEHNlb0K/7j
 THX9OW0bQMrDZj/REtaKsZQv11HVApPE3VuMu5meWfMW8OA10oBF7w9bmCagYSUg/Ni7pxpQnO2
 6abwe5EK0OSjc1g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: b3xJNccnE72ikIEt-Sc8c_yY1Csv-CFz
X-Proofpoint-ORIG-GUID: b3xJNccnE72ikIEt-Sc8c_yY1Csv-CFz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX8BxC9PTeU/1Q
 sj9pSaa/CFWzT1lkSJZ89/uKW6EXOhwSOUawh0Ifsq3SOGZzkoyanYqML3f4EVLEaNiKRmJcdlc
 Sry8HCMPzt2CdKlr+NRXWeZzp7MZP/8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX5osYJE17k0oy
 kLBQzttXxXU6np9C0pan8yL4YrxzQ30SxE8eBUGbuzZEXfo1j2o6I0b7YVNoumolv7XNMnMFzF+
 xspr84Vs7w+oXbAYfyLf8K4+0zv5jZ0a0NaeQmUgj+D9L6pHNpDzSak+UlPp5fitR8CA0u6Gy32
 6TTF5wnvSB2eG9eszeP3GpR9GgXk/Z+dFJFLzTTv93Wyw/dsyeEl/iH6dhwj/twDoZnTN/qkXCZ
 jZt4D/1fYwNdX72NOzTstJAeZSqRSbHxW5Ws+m6zkTWhWJJHtL1wixy4dsLg2uXdRAZZIzL1y/u
 tM+T4DfQvrdBsoMeoSUVhILBulGWqe2vLj4Mps8fegeSQfQZvYuIw1MVScscj0dAw95tD5mHzme
 Szs1WeHEW4mcNUJgx7JmhbptLl03Hj7/DSjdgs9Jfd7RmYBvuDLMqhUfrU7HQPCJ4pUMPbr7DF/
 LmW5hPGUHP2o0BMfC9A==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2297d8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=APnRsbXsyVRh17_g0HIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC. It comes in two variants:
the firmware-managed, gearvm-based one and the embedded Seca with
clocks, interconnects and PHYs controlled from linux.

Add initial device tree support for the Qualcomm Seca automotive SoC
and the Seca Ride board in gearvm and embedded flavors:

 - dt-bindings: Seca in the Qualcomm SoC names and the Seca Ride board
   compatibles
 - Base SoC device tree (seca.dtsi)
 - Seca GearVM layer (seca-gearvm.dtsi), where a VM manages platform
   resources as SCMI server, and the Seca Ride board (seca-ride.dts)
 - Seca Embedded layer (seca-embedded.dtsi) where linux is in charge of
   platform resources, and the Seca Ride Embedded board
   (seca-ride-embedded.dts)

Firmware managed (GearVM) device compatibles use the SA8787P part
number while blocks described in seca.dtsi keep the "seca" prefix.

All dependencies for this series are tracked in the b4 commit.

This is v7.6 material, a lot of dependencies are still on the list but
are unlikely to change much. This series adds basic boot-to-shell
support and is deliberately kept small in scope, more features will be
sent on top of this one once its in linux-next.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v4:
- Use the corrected compatible for the TCSR clock controller
- Describe the PDP SCMI shmem as mmio-sram
- Fix the SID mappings for QUPv3 nodes
- Link to v3: https://patch.msgid.link/20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com

Changes in v3:
- Split the GearVM layer (seca-gearvm.dtsi) out of the Seca Ride board
  patch into a separate patch
- Use the SA8787P part number for the firmware-managed nodes in
  seca-gearvm.dtsi (GENI QUP wrapper, I2C, SPI, UART, debug UART and
  UFS) instead of qcom,secaau-*, just like Nord does with SA8797P
- Use the qcom,sa8787p-ride and qcom,sa8787p-ride-embedded board
  compatibles, with the qcom,seca fallback
- Fix the case of "Seca" in the model strings
- Update the binding dependencies
- seca.dtsi:
  - Shrink the PDC register span to 0x10000 (Konrad)
  - Rename the CPU idle state label to core_off_c4, as in nord.dtsi
    (Konrad)
  - Make uart14 a regular GENI UART, only uart15 is the debug UART
    (Konrad)
  - Add the missing i2c15 and spi15 controllers (QUP2 SE1)
  - Use the correct virtual timer interrupt for timer frame 0
    (GIC_SPI 31 instead of 36)
  - Cover UFS_RESET in the TLMM gpio-ranges (182 instead of 181 pins)
  - Rename the uefi-log reserved region to uefi-log-region
- seca-gearvm.dtsi: Add i2c15 and spi15, use the regular UART
  compatible for uart14
- seca-embedded.dtsi:
  - Add the clocks, interconnects and pins for i2c15 and spi15
  - Sort the pins of the QUP SPI pinctrl states by pin index (Konrad)
  - Keep the QUP wrappers dma-coherent; SE DMA verified on QUP2
    (Konrad)
- seca-ride.dts: Fix the sleep clock frequency (32000 Hz)
- seca-ride-embedded.dts: Describe the PMIC LDOs as RPMh regulators
  instead of fixed regulators
- Link to v2: https://patch.msgid.link/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Changes in v2:
- Add support for the Embedded variant of Seca
- Add Seca to the SoC names in qcom-soc.yaml (new patch) (Krzysztof)
- seca.dtsi:
  - Use 0x02000153 for the domain_ss3 idle state; 0x0200c353 resets the
    board during boot (Tyler)
  - Fix the uart19 interrupt to GIC_SPI 587, the same as i2c19 and spi19
    (Konrad, Sashiko)
  - Add #address-cells and #size-cells to the I2C and SPI nodes
    (Konrad, Sashiko)
  - Let the bootloader fill in the memory size (Konrad, Sashiko)
  - Add the qcom,apss-wdt-seca compatible to the watchdog
    (Konrad, Sashiko)
- seca-ride.dts: Drop the unused scmi0 node and the status of pdp_scmi
  and qupv3_2, which are already enabled (Konrad, Sashiko)
- Link to v1: https://lore.kernel.org/all/cover.1795517711.git.yadu.mg@oss.qualcomm.com/

---
Bartosz Golaszewski (2):
      arm64: dts: qcom: add devicetree for the Seca Embedded variant
      arm64: dts: qcom: add devicetree for the Seca Ride Embedded board

Yadu M G (5):
      dt-bindings: arm: qcom-soc: add Seca to Qualcomm SoC names
      dt-bindings: arm: qcom: document Seca Ride boards
      arm64: dts: qcom: add base devicetree for the Seca SoC
      arm64: dts: qcom: add devicetree for the Seca GearVM variant
      arm64: dts: qcom: add devicetree for the Seca Ride board

 .../devicetree/bindings/arm/qcom-soc.yaml          |    4 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |    6 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 arch/arm64/boot/dts/qcom/seca-embedded.dtsi        | 1865 +++++++++++
 arch/arm64/boot/dts/qcom/seca-gearvm.dtsi          | 2880 ++++++++++++++++
 arch/arm64/boot/dts/qcom/seca-ride-embedded.dts    |  163 +
 arch/arm64/boot/dts/qcom/seca-ride.dts             |   69 +
 arch/arm64/boot/dts/qcom/seca.dtsi                 | 3521 ++++++++++++++++++++
 8 files changed, 8508 insertions(+), 2 deletions(-)
---
base-commit: 9e5e8f647d0c85b7ee777d2b1e2ff1df9b0a6fca
change-id: 20261127-seca-base-dts-a2cc0ff3f802
prerequisite-message-id: <cover.1796846406.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 7399b1c51f0c1f6112ba6bc70eaf5b5dcebbcc6f
prerequisite-patch-id: 8a1bc7e0ff73c06fffa80209a01437e9a3508bdf
prerequisite-message-id: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 13e83254e1811e9eace31602b8c0ccaef0088c8c
prerequisite-message-id: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: ea118dfd714c013bfc05ec8ac3ed6c3b81b71478
prerequisite-message-id: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 0c65b3171a0b021e90c4e564867baeffe972de90
prerequisite-message-id: <07d2545b5bb6bc292ea394e1683ab3c5b757fe94.1796214626.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 0ab3e46ac2932ee763320730032034428027eed2
prerequisite-message-id: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: fba35dee2ae499084b22f7c016ef44994349fc58
prerequisite-patch-id: ff676b22a0a3298815597ca9f346652bdb8ecacd
prerequisite-message-id: <20261202-seca-interconnects-v2-0-627c7b0cc232@oss.qualcomm.com>
prerequisite-patch-id: 4e6b75239147eb16140d5c7b895f526c8607026b
prerequisite-patch-id: 96620675e2848010168e5e0fbfecc7904bbb271f
prerequisite-message-id: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>
prerequisite-patch-id: 6490287ea56a052fabc7789493734f78512af0fa
prerequisite-message-id: <20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com>
prerequisite-patch-id: c5579ff9f5747748cc217ddedec8fe0af7d86fac
prerequisite-message-id: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
prerequisite-patch-id: 43e87e951b0b4336389ad19103cb14b36b054f6c
prerequisite-patch-id: 68428bd91eb89b4e776c10b9d8327fc94cd04132

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

