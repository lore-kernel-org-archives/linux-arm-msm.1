Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404876;
	b=dQv92+/HCN6J8Bxm4vrebGV/MJehevW2wv3qcP57whbwp12d5JSEREUPr0Fj1putehBA
	 +umNXIPkZTHsnwwBuoDhV9L9jMqpBxi6u/JnwugHZKmed1W3KP9ANE5LSZgzUTqBnU9SE
	 rxLx9aFF7RPBAg3gDMHbkECAQoOtV1T/GJgSvA/FtnaA9Nk9lFdmysZtzgdq+9gW3rWIL
	 e6p08VVMoS9n7HLP/ZSdyt0yBLSPMJCB8ua1ddot5bx+tsmtMOE6qE9NmC5SWLPpFpvlX
	 lqa8UgPOM4IdyIPh+z1izPkZwLvjUeuJa6mK/nvwjWJM37A1Vu8jdq+Gju0EpAZ5EwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4c7/P9pW6y14mroApsP5EAUTu7+kDQTNoH+6PVO3Y+A=;
	b=t1OxZIcwTCKOeh3oGrgLJ6rqDsOEw06Wa5cNLEiK0aoJHlZuX95C72eU7vN+AdKPChhz
	 NnbmonsHT/SR3OpLijIQxRg/bO8VuxOKdh+g5j+AOHILnSyc/KIhXJ1MW0v/KvWbqituv
	 woBGsc9KRkNUZ0DpNV2iy0kRvn3gEDFHNSyjGew9F7uwBjgzz5GT6AnLdzJbhD2EiwPgJ
	 CJyybxKuMgKNA+a3j6wsXAfZ5zLYsF6T/5t5mwb3Lle7TOqvVfB9dt9ZowztubSIbiVvM
	 QANL7QiRR9iP0wRDhwKzod1AEpia9xyNemGdv8thQXsbOz1rlYzduUb2533ZlqV95OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FFbmGO/C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZ+4ayqb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898CB606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898CB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFbmGO/C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZ+4ayqb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rFJZ105779
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4c7/P9pW6y14mroApsP5EA
	UTu7+kDQTNoH+6PVO3Y+A=; b=FFbmGO/CjS2op1Q2QqHnOhV9BN6j8DY8+SnLj0
	GX4yQFKuPTKff4ovtQ5/XaiHi/I73VWWU5r4YZ/iWHurP3YptmBuLRSggv5EImpP
	a89iT3oN+PjwphCS3r4Vd1LxdqEvJWcbXRlMLrE2ugszoRJfFbLLPL9HTuEw5vVC
	wJMx7pHqxGtABq44eYQO3Ogy65H6CWzIRB2Lu1B/+MxnLAHAhXdG+BzQpsCr4Qhv
	FW+GfmHX/++VEUx8q0u7/ocqvJAK8mNJA2UOZlD8uqXQkxKybD4rBMDNoAE3B0BU
	9nOQ8KsYtlxrghZKhU4m0Igl8h1uQ/deWuHvIa5UGEjipeLw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1r900-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:07:54 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a489564e1so1291952eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797404873; x=1798009673; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4c7/P9pW6y14mroApsP5EAUTu7+kDQTNoH+6PVO3Y+A=;
        b=gZ+4ayqb0oekrvqE+kJ6LGHGxsIQtdIu0yNqPfSbHPohYte9Ptvg6Nloycq3PExMm0
         92FPbOBnDdD7jCKyYoc0Jl9Gm5ZRgw4Z1hlRYzuRGxCm3IJq75NC+no07TbDxN360g2T
         l2OZ7iT+/bvbtYdxdMJRT+qTk38ib4+Ty9feIHxAehgIWORhED+srKh8trWHsitPWcYC
         swLuLbkNQgXYRBcAJAqM7XVzWwvH0mb52nTsexN0wSDi04+8PgPQe8frUXxz6PhvMHnf
         nVoODRbFYdhJAryLXkCwyaircDH0U6D3UHpDjfUP+dKJj8PjAaaEzQUpTJ/e05QRbSx2
         LINQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404873; x=1798009673;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4c7/P9pW6y14mroApsP5EAUTu7+kDQTNoH+6PVO3Y+A=;
        b=a+Yw0q6lQNGIwsyFRG6BzTwMe4RIi6AAhXjcyXpkK2fbSFG4yDqqgNY5AVJzxahlmz
         ASAMe1XBPh3X7VAA1l7WvyE4Zp+MEj9+jmhzpUG5Xtrx43XiTpOOT88TMS4ECin2iE9f
         Ut5zoeOjChmvk2v9chDoQ3fBdjZKZQd0ZQy1s9es1F8xzrFI57EBrQq6b8yNehbBD6MY
         KouY+Nb6SvygAKfrIxhIbYjsOh88lPgNVaolsVOPSvuSoYHkDQu3UQ+i9arl28HWZopE
         nnXVLxga1mVOnBSaEq3czDeTkYVdkLmavfJ3dOES8vrvMPogyGsOPBRhwMXZtmXwGQGQ
         p0HA==
X-Forwarded-Encrypted: i=1; AL+hErELdnvXhib9+9O92jD1cLNlwQRYyPcgfmkqeMIAL9bpnnEQs5hY4656FRyL5UOw3mZH5M8HSbR9SYitldD8@vger.kernel.org
X-Gm-Message-State: AB4q+uFdi9cM3cuQDal2uZDW4B8pmP2HILoSq1VPIiYiIJAPlWIENgzj
	3zdkvvslIxoVc1+3ZWCDaXUneJyTPv7JX6g8qR4v3o0QN8EShzP1lMSu+zZFOsxuBxlZXdXWvXi
	+5LjxnKuf1v03COfRTBMoTvGr4IAcAGPFcJrJaxIdBsKlmTnLCsLcYK2e4TBg0HHX7Ohv
X-Gm-Gg: AZFdTZfW+0EPemM1ocoVIBIIMJP09oRdXT1xNuFBWN9c8HBhx0mg1MMs+/EZdG0eaMZ
	DuT5Q3qDuuHKwz9aTYAyQcTt0Io2JtKQeXsArdz2P6HSU77YjhLEoJtiu6ndipX8mYnPahXCk4U
	IoMBlXatWzzMwtRjgLOAD4AbHk0PlRFAD0K41XBVgodzBFEU/RWVLBvcpQU5gQi2wfbICrrUEiF
	R7QR66JNHhE7FuGB4EQ1RsFsKfa4R05IIP+vzpGOHODUE0NOlI/d6VvYbnrt6vfzxIj3K18MAk4
	sM4Fl+lwvgykH1zKDiIUVgmFoy7Zbe5+VyBj7OFHN8tJLyunlsugv9tR3G2ldsdAS9PhR+lGVzc
	BYePqdmyJZ2xT23KV8LPFtPd8TEs7jbhY2zO91MXvCY/jwhydbgCxiizxI4kaF2RVtPDZy/5us3
	TcCThX8lvJiUB/a6ycNDK03w5b/c9YD9wkZbK7F/ZOICBuhZk=
X-Received: by 2002:a05:7300:2207:b0:378:1191:43ca with SMTP id 5a478bee46e88-38a57695fefmr1638928eec.18.1797404873190;
        Tue, 15 Dec 2026 23:07:53 -0800 (PST)
X-Received: by 2002:a05:7300:2207:b0:378:1191:43ca with SMTP id 5a478bee46e88-38a57695fefmr1638896eec.18.1797404872729;
        Tue, 15 Dec 2026 23:07:52 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm1948721eec.21.2026.12.15.23.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:07:52 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Add Embedded USB Debugger support for Glymur
Date: Tue, 15 Dec 2026 23:07:45 -0800
Message-Id: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAME4ImsC/22Nyw6CMBREf4XctSVtw0Nc8R+GBZZbqAGKvZRIC
 P9uQZduJjnJzJwNCJ1Bglu0gcPFkLFjAHmJQHX12CIzTWCQXGZC8itr+3XwjqFvGPlpsm5mmdJ
 KZLrOdZ5AGE4OtXmfp/fqy+QfT1Tz8XQ0OkOzdetpXcTR+wlE+k+wCMYZJqnQUumi4UVpieKXr
 3tlhyEOAdW+7x9uAadOzQAAAA==
X-Change-ID: 20261208-glymur-eud-support-6cfc16fa7f74
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797404871; l=1955;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=/7GPhby4pbtK2sVWL8fWcxX6dXgq2aOma6ihx7sSe6Q=;
 b=gkwfQiRELeIdxDEptgkDwfGy9pxe2PLkQcd/CdDo9zQAfqXr41bEKVrdA+3vt47YvOVO7sKZh
 EEKgJrzw9dMBNbHUT6DQTyDIh+gouCplKjSgeIlmdyH/jDwb/esa2mG
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX9Ll5pRjdirQt
 SL0mzr0v3dWpmDAud59KZD3x/XdeBgd/1+0AgeqPUMBWKRUyQBjjvtwtDxnkSMNriSu/dBggsip
 djDPLqrZt20kh/SWfcUmtS3cx956bN/BpH+BUfg/F/XA2K4/Sm8alqP05Q+zGTom+i1Y4aSvBt7
 q6oNrc3b7lDa5T/7LQbCbAbDYOUo6KE9aKKK+hzRpJ6R4C4ipXmnnqungEmzDSjp01tgWJnfNnL
 05DqXp9WybVQVrsGlUcvCFasbFv6HO5g9ECjckm2MrYHHqXQVKlQPIf+MEnquCPuJ1vTyaT6/ZO
 GOljEZEFwNk29+d1eF0gV+saaOnuPL4nY7zvRP2TmagqFBm4B5FT2ovQM4zORUMUywTWGVXWCkr
 DgJUjlZe2bOp15MzKr5H8OLPubo6Jeh1GR3Xseht+Mexhki0T7gXzmroe2wr1ohxQKOPhPkvrjw
 hQl22DL3ArOaB7LMWqQ==
X-Proofpoint-ORIG-GUID: LWItC3xrNKhstml_jQGdtOsgDWP7SOEk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXxYKvFhSDb+hV
 ln/5+OcKFS7or9gvGtb6KeSJy0PzZ3bQHLLPvR1ZKE6S6jIGLGFlwTuCf1xX4YRxTu+VzsPb0sZ
 ZSIifut2HGRf+uEbF5Bxl1FsPF2KMKE=
X-Proofpoint-GUID: LWItC3xrNKhstml_jQGdtOsgDWP7SOEk
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2238ca cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=pcW7YbmflD1K6wwtiAkA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160028

Add Embedded USB Debugger support for Glymur.

The EUD sits on the primary high-speed UTMI path of USB0 and allows the
SoC to be debugged over the USB-C port.

The series adds the Glymur EUD compatible to the binding, describes the
EUD block in the Glymur SoC DTSI, and routes the USB0 Type-C connector
of the Glymur CRD and of the Glymur and Mahua laptop boards through the
EUD instead of directly to the DWC3 high-speed endpoint.

---
Changes in v2:
- keep the EUD node disabled in glymur.dtsi and enable it
  only on the boards that route their connector through it, since
  the probe fails on the QCBs where usb_0 is disabled (Sashiko)
- drop the unused eud0 label (Konrad)
- Patch 2: collect Reviewed-by from Konrad
- Link to v1: https://patch.msgid.link/20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com

---
Gopikrishna Garmidi (2):
      dt-bindings: soc: qcom: eud: Add Glymur EUD compatible
      arm64: dts: qcom: glymur: Add EUD node and route USB connector through it

 .../devicetree/bindings/soc/qcom/qcom,eud.yaml     | 15 +++++++++
 .../boot/dts/qcom/glymur-asus-ascent-qn10.dts      | 14 +++++---
 .../dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts  | 14 +++++---
 .../dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts  | 14 +++++---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 14 +++++---
 .../boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts    | 14 +++++---
 .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   | 14 +++++---
 .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    | 14 +++++---
 arch/arm64/boot/dts/qcom/glymur.dtsi               | 38 ++++++++++++++++++++++
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 14 +++++---
 10 files changed, 125 insertions(+), 40 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261208-glymur-eud-support-6cfc16fa7f74

Best regards,
--  
Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

