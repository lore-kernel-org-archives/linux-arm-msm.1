Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104842;
	b=zXDdqLWOd+YxIHeij6lzWGfEiORTAIMOKxDZYU8TcsgLIlcw2rapn/ujPyE6WFyKVKo5
	 hlzMCewNw2NYNCse2/Vxqoo/D9NbaK5rudYMC54JnP0quFArW6x5HtES3yLXQfssOQgwv
	 Olz33Bp1wSv81TNGl86lsqfnn2fY/iXRfZd70WKkDlio+z26pLx1NPz20fK2U+AdoQv6O
	 vbn4AcBF2TmkzqRwQNbEzzsfEkwNDibf6DkvRI3+DzgL2450/dCQ7AjNBm/gWNa+WLTdv
	 mYcXxGQoYKOXVBSRDzsSdltEBNbh+0lHzyK62a8CbpOEopz36v5xFhXy41xop4rTLYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SpJ0K9bRy26dBR5tUzsNdccOIOy6jakfK93kMCEzTiE=;
	b=OOQrkZudA6m+5vqiYnoOTsK5CDnNFiQy3TD3ldkPsLmDbH8tEha21maO4BAw16KHhTpw
	 Hi/RqcZkzs3fMQWdHW3AGXVDbjzsJ+RCLWKw7XQpN+Tjvqm3RAMMjCeQ8UN3CPOUvysKI
	 OJKcBntkB8ETz4wHrDDX3TpAl26bSx740n6MrJgVxIgKc0zdqdpz/pfuobIQOnjA5laUN
	 EM9g7WChsIk1jDMZReA+tHXoA1mIpPWbZqPKdERUba3c5NKZSDWis8zIhe59hYW97KD9F
	 cQ2LWjBcaW4r2deg6aCaRkAa5N7h5oRGNRel0vTRFdbu5sjcB765Gal/sFyvXUJgDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuMGetZS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JG/FZC6+";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081C4606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 06:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 081C4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuMGetZS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JG/FZC6+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L9mY024667
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 06:00:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=SpJ0K9bRy26dBR5tUzsNdc
	cOIOy6jakfK93kMCEzTiE=; b=kuMGetZSRPGFtWCn8fitrhg84/81h0Dd9eiFcw
	x1dUvMLdb8xIiWIXyfBaLY3tPbnWowVOmIKEwrJuBRX4r3NCIiamuYTLrer4NKu3
	f06IqDnLEnEv3N52NPkzOwWzSbrV0kfN0RsFK8ogkKKuOAjEEOFYINAMH+445kVG
	q1Wu002bPyD0+QWxzoBDqalZGA2z8aRcx58FD7v0anBrC7P+Ava8rPibTge2NiQ+
	r/qyHeyUaGT9adGqfAkMc/J6gYfCMa3W7o9cp8+rdzE1KwxrC8C3beKN6VUrkYvf
	tLlXhy42bha39/oc7CEC+1rkFvxoAE7piorg5tJuz8HBuzvQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgsx2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:00:39 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a01e2962a1so8972185b3a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796104839; x=1796709639; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SpJ0K9bRy26dBR5tUzsNdccOIOy6jakfK93kMCEzTiE=;
        b=JG/FZC6+zyJKpFIY9iwGlOZSwGOtwS1la2atqGjdqXGUTqi32BCFRCi1E1a7/jQeCS
         ZFUV3WB/XxHHK1r/kyctxArdchJdSjrkr7/gnkXVC+BnFAfZyie7okjp95s9EVmr0jMZ
         fE4q5Uwb5q8gwILawuxWoGa+6DbzKzPEBB3o8BLRv9ZyPSGjBrN0U6Vy1SCyyT6z1y/5
         i6sTiQ6r0EucicIhgnQiawYLTUAQIEaOFiFZ963CCW4sw4ozT0m9IHInbfOLdw4ZgO0h
         P3LT5cQZfaelXqxSMBto4FZJbmeo5Gp8HWxag03W8a/eM8jfUIbovsDYooOY5FmweXWU
         IWfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104839; x=1796709639;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SpJ0K9bRy26dBR5tUzsNdccOIOy6jakfK93kMCEzTiE=;
        b=No0KJ1RpQylhszbup6JPMZgAnoCGBXNWojVwsCbKgJ6TM05IfJtfnaHHd7wmp3E9mv
         SATQ7PELmNRBnrC6y/0ZWSXyi3sQ4PyK1s/q3qXAFvCX9DtObP9RJu1YdSF3THsh5UE2
         bOSFgTw8GmpODj7hdmgjil8tp0nRuAl3TldTGYu4YxEQJlw99+d3TRLcsUqehUdAfjAt
         RSRM/rrVH1KJiHoi0ajXL+A7eGl0CgIEhdnKU5c0QZ43F9Oim2O1YG6A8DzOLEZMv+e0
         9lpowubZ5AtMB+oqciCmIYdFNKRnbVyrjrBRZTo0XM9ZlsaIXGbBwlZtcFRKa1iV9K90
         DUfg==
X-Gm-Message-State: APuU4Z/WGer17xAW0S9ibz+gKzTKz0v3WgE/5MMnGL/Wi4aORMZUz+SP
	fMOoEjRojp2lH+L/LDCYpM6YfR2f88lU7jP9/5Dd3EKXXqzOI/yWRcmHlQ/IoBorKEgq8QjBNiF
	fnOPwz8S0Vk6Tkps1u+TiVtScYeWe88ojXIwFjE/bmi/R+m8HwnHlwaONfaQBovakuME=
X-Gm-Gg: AZFdTZcivaTsNeIsTpszIGtceqoFIb2QceSPNYL7dJzzuGo+Gqba7QW8VwBc2RrIyK7
	zXO2CzRNpReZ+AFBcDqZcO5B5LaqfKw1zaGv8Uud2rBeUJeeVfbp5N4aX9dNExxS50fElQGkRws
	WZWrKWeHba+8whxSEmOry95P4x/J/4dzmHt3YmqtCDzJ4uC84C9Vj4W7Kr3MezlhivjfVv03IHS
	pt59MyZl/V4kkRsCMmEYBDuuynpIw9XgPqBNuJRdDL89TmyT+gLBXWJSIlr/VS9k2HgBf1jpu+/
	6W1yKcq20NHqk1tXGuQa13EosKp3OxVSl31inYX3paD5lHLWyQOoTIMb3ZyusExXxu1WFZq61S4
	vg0L+miRMYhd3cPOdGNDKZKKnYjloR7DHz4lGJnYvokeDFiToGRc2moLkOYfRhFzu8xkRCpv8v6
	8WeFs=
X-Received: by 2002:aa7:88d4:0:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8c8794b8edemr35601125b3a.2.1796104838652;
        Mon, 30 Nov 2026 22:00:38 -0800 (PST)
X-Received: by 2002:aa7:88d4:0:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8c8794b8edemr35601072b3a.2.1796104838136;
        Mon, 30 Nov 2026 22:00:38 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm7332305b3a.38.2026.11.30.22.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:00:37 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Subject: [PATCH v2 0/3] qcom_battmgr: Add batteryless DC-adapter MAINS
 support
Date: Tue, 01 Dec 2026 11:30:11 +0530
Message-Id: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGtiDmsC/22NQQ6CMBREr2K6tqS/DVpceQ9DSGk/UiMU+4FoC
 He34NbNJC+ZebMwwuiR2OWwsIizJx/6BPJ4YLY1/R25d4mZFPIEoAQ3zlXOVr6vaBqGEEeuEWq
 lINcCFUu7IWLj37vzVv6YpvqBdtxEW6P1NIb42U9n2Hq7X+Sg//hn4IIraGpjlCz0ubgGouw1m
 acNXZelYOW6rl+9r6EyywAAAA==
X-Change-ID: 20261130-add_dc_in_support-8e1b331580e3
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, raj.aryan@oss.qualcomm.com,
        kamal.wadhwa@oss.qualcomm.com, jishnu.prakash@oss.qualcomm.com,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796104833; l=3037;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=l+tFjHf4LbDQIZY7V0KFMG+uJUkYSBHFGZRRndNr7fk=;
 b=QuhhdJhIK6pcow54OLI9isOGnPjJHf9037NHtUETmNzZiGekt5LrVNtRvoN85nJy3yP928Yma
 7HC2oqX6JJWCGdMjjDjckH4zQfGhj0hwNcrY1YQSkhqRrqY1qRdhCqs
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX6ti1kTwCXFrB
 EasMGEyM0kW9m/UKL0GLCgm+V7z6FZBRwNJpKHvHmUNQZfpEf0xwbeUlmuh/Wsdbb1Dqe5Pcsd7
 gQP9y/CcA+hI7bLD72zx6zAv9hRnkxtLRFmpXeczjY7hgGn3jy+L4V51mkwwhTzt6Kyrn9umcWw
 p1eie7TaremhhNQRzrF5YW5EBBSSI85TdHmWqfCojDDi1y66GTZRSa7+VO0sQ3BRl1yn6JCpY9A
 3rgePipGkTLCZAeIOFg4+V1tab+bFeXgJ2iO4pbc4zn5OZD29Ge/T/oep6UGUo8iusVd+O/UoyX
 Hg710+0GZXbXmtgeksVvcH3s+0w45zKDzmf1vYRg80oRp1Rsv0STnrcekRPimPNZmm74TN4NLKY
 ZNqPlRMJs8ZerT3lQVjATesNm8WsclEPLt3FPbJSIL5u6bUhut6S4d4lmY6LrgZnXsepyfgbQGZ
 pR9++lQFJdvrbeUSxGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX3p9P4cR5IBBQ
 aWxAJcBfLspOln+0ITzt1GeVdqhr4vJBRfUHt9MS3FUCkcpS1MGMbhcsgqPfBdahcSr3JcsJdm/
 bIwRbO6cjt3JOczK7HA78pdPW+bZYs4=
X-Proofpoint-GUID: demRI47Luvb5aLRoVjoutxB4UUAAUPwO
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e6287 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RSecXgg5jnUiul4ZnbEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: demRI47Luvb5aLRoVjoutxB4UUAAUPwO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010023

On batteryless boards powered by 12V DC adapters, registering the
power supply as BATTERY causes userspace to incorrectly trigger
battery power-saving sequences.

v1 introduced a "qcom,batteryless" boolean DT property to solve
this,but review feedback pointed out that this is too narrow: the driver
also unconditionally registers ac/battery/usb/wireless power supplies
on other qcs6490-rb3gen2-based boards regardless of what hardware is
actually present, since the pmic-glink firmware is generic across all
qcs6490-rb3gen2 targets and exposes the same interfaces whether or not
the board has a battery, a USB port, or wireless charging hardware.

This series replaces "qcom,batteryless" with a more general optional
"qcom,battmgr-interfaces" string-list property that names exactly
which of ac/battery/usb/wireless a board implements, and updates the
driver to only register those power supplies. The batteryless
DC-adapter case is now expressed by listing "ac" without "battery".

---
Changes in v2:
- Replace the "qcom,batteryless" boolean with a general
  "qcom,battmgr-interfaces" string-list property (ac, battery, usb,
  wireless), per review feedback.
- Gate all four power-supply registrations (not just battery) in
  qcom_battmgr_probe() on the interfaces actually requested.
- Guard power_supply_changed() dispatch against now-possibly-NULL
  power supply pointers.
- Add a new patch updating qcs6490-rb3gen2 to use 
  "qcom,battmgr-interfaces = "ac", "usb";", fixing the exact issue
  reported against that board.
- Link to v1: https://lore.kernel.org/r/20260518-add_dc_in_support-v1-0-31fbaa329879@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-pm@vger.kernel.org
Cc: raj.aryan@oss.qualcomm.com
Cc: kamal.wadhwa@oss.qualcomm.com
Cc: jishnu.prakash@oss.qualcomm.com
Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>

---
Rakesh Kota (3):
      dt-bindings: soc: qcom: pmic-glink: Document battmgr-interfaces property
      power: supply: qcom_battmgr: Gate power supplies on battmgr-interfaces
      arm64: dts: qcom: qcs6490-rb3gen2: Fix power-supply reporting on batteryless

 .../bindings/soc/qcom/qcom,pmic-glink.yaml         |  21 +++
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts       |   1 +
 .../dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts  |   1 +
 .../boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts |   1 +
 drivers/power/supply/qcom_battmgr.c                | 201 ++++++++++++++++-----
 5 files changed, 179 insertions(+), 46 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-add_dc_in_support-8e1b331580e3

Best regards,
--  
Rakesh Kota <rakesh.kota@oss.qualcomm.com>

