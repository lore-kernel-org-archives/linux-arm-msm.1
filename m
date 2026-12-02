Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221011;
	b=3L2Js4Zpj0gyQK7372GFKNwQKtsWCTHgZG+bYDvRyG+2AIOsdR6Duik8rzh7DXBRk92O
	 WadR8a9qYwvir5YvpQmvWbnvP6psc43zcstTTfFWhE8juNgPDPX+b+cYHAAgk8CIzOmBQ
	 LqOjaB+po6ySMCiqciGjpAHo3f6P0Y4qoIqOH03ebTEIBpp08o5quCa6+FWtcswZRuPQH
	 iUq2u9uKHItICIpRxFpMIOYs9uyW8jTMXdpwjTYmJLEhL2fEoILU4TG+v+VYmX/v2gcZ9
	 q7MByg1TGj64QCGnQOV+8SQUL+sF7gpBU9LXA2d6dCg51H0hfpjqoCZMdVsIgOJ/ITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
	b=pAdquX7LIffaLxsBMH19jnVew64vnwtY38vFmgxmTtwfWteHS/H3/eA+JICykAFfUgoX
	 IKtoqJObF/is7AbAVr7WqfCnZZ45ZmBIf5ozY0r1LvQ5t0QX6aVrtWA/my+WUssIgOglP
	 FCVZHh+yw15oUzXK+9/NCKaG8mwYFhs8OwnYknStZ0F0md/1y3Ik8211lXCxmtPUHmcA4
	 7T8yFG/9IjokpLeE4qljUg+SaYm6zFRtQAwC9E2KNj7O77CisyVikWhvSOmMcoop9okUL
	 P7tsJOCFA993oWDZeJI3eeaF+bRGffZ+Wh+ChUf0eR6FE/mEzLA6mZFTAhiv+BjWSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOxxopKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/VMAKfB";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED3B606A332
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED3B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOxxopKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/VMAKfB
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AB8oU3653881
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:16:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2f
	vrHi4Wi0=; b=HOxxopKwsfysSq5VrDS/Z2eVuW5YV2EvUkgjMaj4NpXdajWFaIb
	l5aKPOXbuhEidUVNXr5BQ19BJhX5XJ5YVAINerKnCmoU3c4ArwL+lBLPMxagOPKf
	Nlxwd12qtkZ5VtFecq2pAhgi8pBTs4h0cc0Ghbah7jBMpvjfoC1alA0IdNhL0yc5
	VqKfieodeGOKnAYHavuw2AxZ3PAfg5ufVOencghebhW2KoKhZrj2FGNjLKIpzTSY
	Ng/1roQUptR0dOwJr3tlvB/PINqOUmD7O703/s0D/AEBvO6sNYw0azIUe2Vi2PKG
	E5N04CUqrl3CtMSk5AwY5Q3kBWsalUV2j1Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx0vvh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:16:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04004edf1so83912655ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796221009; x=1796825809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
        b=V/VMAKfB8CsQU4L2VGQJzl8Ltt748pzoD2SRlynUqZNuu96TScZJ6dGLoAH829xJtD
         SAvj/sDSIzgws8CIGsD4PJqHIjIM0ffWFapzPf/EoVkctZp1kMntCZi+JsJ0xQvNzM0k
         lRvzBgZ8FVyJ0foLYdQfln491yVqPYJDLk+yrgC2vlZDkceSxHZd/DaI+0TC8GJ980kJ
         vnI7Sm6nT74ZKawNMOYl8h1byX9nh+NmsEt6Yf+tKX0s1Vd0LQS9HFGzeFYIun0gKGUP
         2LhThkPrjdnnirJ3o0Wc+FAV4CSPoIVYRsQ8864yI9hvOjXLPhlQZ0iu76buyjMu3077
         evrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221009; x=1796825809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v06V8QRUXtzs39lGTPKsJBwimvruztjjT2fvrHi4Wi0=;
        b=PmwuJvo/m5qoR5GwA16XWtr2nwOvhjkCp+Rw7jhqK0Sqf3/1FOCGODa2Li/JCQmSrj
         vvzzsfhczVP9yNBLjFaqfCBm5hynFhHlGYdrz0t+FeqqCs60Mx56aZSRKHLuSXOibfDR
         J5usWayQkkFpZAL2XN5uSfpcyvxGrPuHAN7eNY5US5r3ACWSe/1g8mYn9BdEGlV9TSKQ
         M0Fc2WtP0dgUV2E9ZN1SqX2X2pok97zTVIu3Pc7fkQ6zugwycEdqnZKTWgRkwHtH9pFZ
         QtUo481OY5bpUuxpuBad716PRlpRAYdkIU15JBY+lqWdYcVdS359VhcNpbgKOq9B0Koo
         WQ6A==
X-Gm-Message-State: APuU4Z+jgBlhPlk/js6CTJCP28cP677HNNlxc+2U6RI/VbGyEUKtvH10
	A7Re4jANSsDLRFPmZzeb761SxSBPS94qgAKPSmrPETtvBMjsRfJI25cq1eB5zlwwaeBViWMJ8rO
	JNAQ5Y3Le7bao+P87JlUZVb/0YpoytP5mx7LCQ0OG+fJfi3ayBwbS2xuk6e6Ua/a1Iau5
X-Gm-Gg: AZFdTZfvt9VBDZT7n+h7EnElIeXflppqev7gYQSsQrsoWp+YsXFnfPJ8JCdPdqNU7zj
	cUgjUI0wZuX2KkwVljxncrHSHiuhtuxy66rHouSQ+9lDgcSWKPuNXGgS9a2QqknYc3Acj/AaPwZ
	t1OezQrk+SRY6f0Ygqy07Tkg7HWPcUCuFHpRRP6V+/ymFVvBOxO34algdR7tblHDIan3ZVGTlsS
	5536fPnaXlezEzLBq4KXJG+V7/c3dgHwkGsV/0YlACvOwmJJ9hkC9sGzDREicko+IaWR3OfuCik
	9tWGmWUoHDo5mf4+L8ZlLS8bpf/hI3sDldCkiqLakQJkB4ty5F33fNVcRCuJ/it7Umh7F3SWvSx
	6imje7dZ//LOWYgXrI2EfQJhUXZi1IcDSpnECuQPbO7CjfRkjc07cxONMGpfOJr7fNhoBq3wdQ5
	9C0kNb/TkS2gOlKFBtahRE0uAnMhBmrNCK3usHtjOtubBb5QT9ou6GNv8=
X-Received: by 2002:a17:902:e74c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f03f118b18mr407197335ad.14.1796221009485;
        Wed, 02 Dec 2026 06:16:49 -0800 (PST)
X-Received: by 2002:a17:902:e74c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f03f118b18mr407196945ad.14.1796221008961;
        Wed, 02 Dec 2026 06:16:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f14c8a7281sm54505545ad.61.2026.12.02.06.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:16:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v2 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Wed,  2 Dec 2026 19:46:41 +0530
Message-ID: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b102852 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: BEi233CDcarVLT0hFYxpdY6AR4w9ysOD
X-Proofpoint-ORIG-GUID: BEi233CDcarVLT0hFYxpdY6AR4w9ysOD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX6trUCskZyNNb
 F27cfYhdMGrnAxiM1ZsXkjOlQ5WTGytZLNFEPlq3rHcaZRWwzyClL4Sw1jdndHutb9oIPqAqs4i
 5cY0Z4+vaMd9J9GtTkNw1uuCW1oiamE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXxFqDIhl9e2BZ
 nvRH4WQ9Y5eVQRcuOztOGNr4MIl181Tz9ExKNaFhl7xkcJZCl1NtFHx7z1LvD41gvA74lWic5Zi
 PXonic15/NPJJnUAnMj6qZmh2rXT79TI1ol+xxvGA/k0dvNjvW+WQLps1O1JqRE0yZ3pnq47u4f
 3h+PH4v3SP52pNV7iqCwFAc3gSmky22c6LOHyRXBMHlYVuUEKNPHxap4/ZfGeIoLllw/GJiKTu+
 +ip//ZwTMV74IpDkmQDX3tvBK69uKpNJeDuUevQshO66OE+415IHc+GJ4rohX4UAfo+Yy9muiKJ
 s0e3kk7+ntS0AJmjXAhGRNQwOCIisFE1XpKAGpTwVK0Ftiz3Erqv0XTN9ifKxJefmQSUh4QTu6W
 PSmM77r0l+HGwTKZwa1iF4LH7szYahAxfmtKu9ek+3L7692VdSYUuS7ArrrTbsnku8C/1DFUxbT
 Ed2pAV1PkMVs8qZd3rQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056

Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
several peripherals (clocks, regulators, PHYs, resets) are managed by
firmware and exposed to Linux over SCMI. Those firmware-managed
controllers use qcom,secaau-* compatibles, while blocks managed by
Linux use qcom,seca-*.

Add the TLMM pin controller binding and driver for Seca.

The Seca SoC device tree will be posted separately, once the
bindings are in place.

Changes in v2:
- Introduce Seca in the cover letter (Mukesh)
- binding: drop the redundant "bindings" from the subject (Sashiko)
- driver: no changes; keep Konrad's Reviewed-by

v1: https://lore.kernel.org/r/cover.1795517583.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: pinctrl: qcom: Add Seca TLMM
  pinctrl: qcom: Add Seca pinctrl driver

 .../bindings/pinctrl/qcom,seca-tlmm.yaml      |  135 ++
 drivers/pinctrl/qcom/Kconfig.msm              |   11 +
 drivers/pinctrl/qcom/Makefile                 |    1 +
 drivers/pinctrl/qcom/pinctrl-seca.c           | 1705 +++++++++++++++++
 4 files changed, 1852 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
 create mode 100644 drivers/pinctrl/qcom/pinctrl-seca.c


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

