Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758202;
	b=OhKQthj0iwFUbtdSLSLgagd5GIdx3O2KebjMH9ZfuvMJL8jwarGOBpV7G/dKcsdulTZ+
	 5tlNr7JxQaJ+cannwjKswDOlLkBvpOj6c0CsoJE9ywcn5oyZp8o/q++X5hqtguTiJfYNS
	 /wwn9jZfsrOrPK/eghH7hw1wQLfLiVB8Vlmge/IxhgfYsE3SY+1X9F50ZWuEi9V5GEqI+
	 K7Y1wgKgk5UfFDe/1o382WV51mbaQloz3gBF812gwMVdCAP5AoWo1GHmAp70KQ5qHWRUl
	 qe9tEnsUIHCFLUV2U8TRQ5si2cEpvy5+FEP7Vr88fgTdLyDJuytza16ko9DbfgAaFWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758202;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=toIOE5JUPtYrW71Q5Q9/OG7sMUkSHucTq5bAZbbVejQ=;
	b=DKou1zuI0KIJtwKzatYZ6lKNy7+R/DNhQ9/tS0jAOH7WZNyfBeg058zFS8LFKVUo6Cny
	 eLLTWFPN/HDV4pkgKcF2nDH8rRBsjSOCGFCILzwIgyWjgYKQCWAUoJKdBuzPLBssbIwH0
	 y5DjncQISHRvfGljGHkMJ80BBThvF9hVY11bKXu3IBp1dQllGyNemlIi+wolfI2It3QT7
	 8NHxpTrrRoX3AYYT3zO9JIqqsbF2TWQFeCGphoS9H3E8MvyN3+c7PPK4lxopYY4TY1RVk
	 IrIfWvKRa+qLXAfbaYEeUgFheDYWtK9ew+wnC57QthCSSVqwERNCXySxefkqZYSTUuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZVE/8gyF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRLgdy0r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D139606A339
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 19:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D139606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVE/8gyF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRLgdy0r
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Is2Vf1579461
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 19:30:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=toIOE5JUPtYrW71Q5Q9/OG
	7sMUkSHucTq5bAZbbVejQ=; b=ZVE/8gyFffupXOfl1gpVtC1VLxQ57mZXxX4ezL
	aAEqb+py2xILJKAcodRgFZ/Vs1q4GLPp/sPdzWv9H1rQq3Un5rn9WGvW0eQo0Jzr
	A2Q5SqAx6irASFFi/PqKIOdLZolplI9/CAFV4PI23hFzo4VR9QDrcB5tHgqnhPnM
	zwXo7TlcOKOYuCMoDJhthAWMJmCRUq/SYeyxO+m3PpLFrugfpysebJ0V680mhVg5
	adJ8K4oIu67AXQwXkn5cCp9XnVV+Zk4SrHMe+VITJESLQDtPlLfLZ51pE3IoBWRQ
	isKpUmh45UCz6L7EkfN2JDpL4sCASux+DGSPM2XV0/YQtNcg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee892q8b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 19:30:00 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990c957f129so1082627241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758200; x=1797363000; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=toIOE5JUPtYrW71Q5Q9/OG7sMUkSHucTq5bAZbbVejQ=;
        b=WRLgdy0rkQquCmvamFE5Eb/ftQ8b03MD+DM+EeRQfHuN6P9Mx2wJ54oxTkGRERzNNK
         KOBEYEA1o6TAvnT6OEOMDVPcO/Cs/HWK9G1bJ8wKrvd93BLgVr0AVJoOX2QKlOtnxNiI
         zJUUNxXDqTsloEKI74qhVh9XFqKw09kFSmPHo4Pmcr9xAD9gmZ8/vnractz1lWW4S/Ho
         x+e48t/zDIKXa9bZyqcaRdAm65bnrLoeZwe78dnH/KPScHSebNtVBforoBq0IYhGvj+C
         oSBDamU++y5nJ5KoMeDloZqiVun6C+AjfUxBAjgLiYQ+pjtyymMCLi09Bmn8KtUvYXjq
         mFHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758200; x=1797363000;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=toIOE5JUPtYrW71Q5Q9/OG7sMUkSHucTq5bAZbbVejQ=;
        b=0zQ56LmeU9a1JxvEIUkgr0dnkhjPWxCfKPnt/l2H8jACuMjLBVD6a+bZQCZaA4aehx
         h64U6G2+sNpeO8vmWWM70Vz1d/1rBTF7zf9j/9FRd9KAAxOwNfgBgW0RH7oy9/S7KVaj
         GhDmOMsf3QbZi4Dbf9SG2hPjo7jwUBfHglpnGXQPcin+BuNlx5qZzFc1yzrzjfjKC1Sc
         Kvwq7I6vajzWU/d1/Q1hVBmzdMZTfC/yzViagVY6p009bmU2LKZUpEmfp/oRzwNqL/Z2
         lEEEYdi/8CTJAFL42Zr0+Uci2i2HDJpKfWc4JlsUKYPkQ6LmKQ3zpKOjbT5fDL5uhWd5
         kbMw==
X-Forwarded-Encrypted: i=1; AL+hErHfXAhVms8d7gcH2yp8j9u8FUD8/gPbvsoU1dNFrVNqrfbVBATiiw0X3tVn0pcMs08cegTrLoQYK6D+w4aQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGBtNLOqZQKJqCn3wQX2jNFXjbwDEHnF+Jb2CwmrlxGY+pDmNag
	bFfY2RGseaHqEJra8L60ZBskQjEbSfPYvmE3Dc4wjVd2Ve0ZRJiI2rhELdBDIZ8/FDsbfY/nj/K
	QlDfgOPQhfhjFOVelFfUCLUm8i87nClfQAusp0Q38R4/5BKC4AOX1SrURHPp1aFFdeJze
X-Gm-Gg: AZFdTZcoVOARfienk4xb6Ww/UITEEQXuz4zZYHaq+cV7Sm0c0hZWGR5ugEuBxPDRZq8
	i42udhb2KEUGosYTImmfDokjrrlCmaaZcVXC1u8f3fvkjWXN2/PssNP3oH9czrhRLdFQJ51bhkQ
	l+X45RjPdPS1mBtPsBdBinmZTpJNYa7l3Y9VImp4Oq8CMwrCKEmEDrcQBiV+zHeqQqp0TggcXSa
	VzwPYDRZNskUpl/1XLQnw7IH96NtVE3IJqwXFO9XQA8bE2z6LSbEHriTh5ENs1mta92oWtzlljE
	9rNoOx0ubBg/XkvUujHCmBJUjVUyWPeqiQSe8kzKpwQpKiQuNATlCx5MGoVaPoVZHkM/fUEuNHI
	WDBPVUjb1VjJ47CUY873kV2991NQ07ugT1kek8THUHIIf3yC/WjeuAEth
X-Received: by 2002:a05:6102:4427:b0:7db:2e75:9dae with SMTP id ada2fe7eead31-7db319397bemr2715231137.45.1796758199968;
        Tue, 08 Dec 2026 11:29:59 -0800 (PST)
X-Received: by 2002:a05:6102:4427:b0:7db:2e75:9dae with SMTP id ada2fe7eead31-7db319397bemr2715210137.45.1796758199298;
        Tue, 08 Dec 2026 11:29:59 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:29:58 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 0/4] platform: arm64: lenovo-thinkpad-t14s: Add support
 for the Gen 7 EC
Date: Tue, 08 Dec 2026 21:29:46 +0200
Message-Id: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NTQ6CMBAF4KuQri3pn0VceQ/jopQBaoRqC42Gc
 HdbjIkaN5O85M33ZuTBGfBon83IQTDe2CEGvsmQ7tTQAjZ1zIgRJiklEo9UeNzCUGDQmJXFtuR
 VrUijUXy5OmjMfeWOp1f2U3UGPSYjNTrjR+se616gqfemi286UExwI9QOaqW0EMXBep/fJnXRt
 u/zeFBaCOzDYPzHYNHgghElY4FL+cdYluUJWCEajwUBAAA=
X-Change-ID: 20261106-t14s-gen7-ec-297593bda0fc
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3325;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=K7cssjFDu0XcfDL33o/02ss+NCyDmiNZEZOmyPJdiIs=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFqwZVG1z6LNYYn52Ln1+u8pIijOwHUTePV1w
 ESt4A1v+USJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhasAAKCRAbX0TJAJUV
 VsRKEACn8KrwzyWG9fBeP0nDG5Vgb0egcmq0IpMjMaaz3Xh+CoVNoP3GxzQ8mJlXInu0lRWKH7L
 gWhajK5xsGxULnduBcOjUYxLIUbuOkwz4HhjJLx5rVheFWtOl/q4jKuDj/R0PTaMdsBnGSGY/8x
 kEVhnL8wJgl3Cab0j3EjlehxvVVfMXnC/wkFnIFSAQELtb35Xdrjn1rPs7kEY3mJzkEhboqXNn0
 A9Dmd+6TgtbVH1jKNupJXNkMp4jMCv2MQITewasPj7zuv3GT+Nb5E8KEbjU94gjRxS8CQ3r1Kdh
 z4KJsG29g7kv+wantWgJbjJ12nlHTv47A61GbfpfiCiRtIyNboS1mZ1dh+/DHxcDvBmaexc/bbK
 B5u7d2VnQE+6HuY5445UzWY1FN1lkzMSPYB6Td/qq4irPP+SkCxVIwCGwYkCTaeR78HDT+ekW6c
 hIAN4C1ykCA3MiPOan+sm4K8mCgJEhFwSCJ+oAzRTIfmUmACNQrQyi4qdnRLkvpW6pPydIUefrm
 TMQMJyjMEzVrVkAKJqGLcrPGZkHZkeuVmuAtTf28q6e7hVhs/ZilcfxIcf6AcQVnMPSxQRudcJy
 vFeL+z8igKuTyqT1FFFssJg+jwI5A8vtrvPdpBjRgO5763pRgezsXFg4lr09s1SusBeT66h7Hnl
 id2V9rxbt7WZ/Rw==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: FsLY_01ivHxMejkivLGoi-kvBCiuK3TC
X-Proofpoint-ORIG-GUID: FsLY_01ivHxMejkivLGoi-kvBCiuK3TC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX3CfEOtaht6/q
 zjZ6S3+eEaYnouxFK2sSWGvkaV1TYmfl1QF0o+mV6UW7g/RwwnAE+Ij8vDFSuphjNFTD17IyugE
 LmFWSyFrtcwE3JevDzE76qQdLnbAPaLsu4s3Dd+dT4CwrmTDjNHOpjqkhHENzXJYlLQ9VTQBBHU
 1h4A7UOvHZpEmQFGvriwjvc+HWxE8mc0JphPlufOKYN5uAwd3iMWKhyhmoXo1xl9eCGc8IAiWhR
 7HEjVc+KtExO+bXHD/Q9Cy5vhZW6m9DbcRAG6AGG4Am2P2GBF5OBx3VQWevUXyDcUWk5cOsdNQE
 45taSfLGCADH5ZDC0Zvq6AxAV2TrfvNgDAiYbJs1PhpAmay5iHLZMz7qFXQiBrTfOyfmrAI7Ta8
 WL4vVuVO+KRbQMS6/QHr0waGHTbclXd2fNFMovqUTzcPs1G4IAVk5WXPrBNyH0LCc4sjHK0HEew
 2f2U6+RFtyu8OyhOymQ==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b185ab8 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=hVGkNeTf3oxAOp4CrzcA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX2cxijv26+IO3
 +JHpRG4+Tarhf8TI+/WyjO/4QhXiZz1qyjikwd365e4SROKLT/ITZWiGBB/JLmoohaBYVvLZ2fg
 nA1QdkV0cMW8VPKTuJjtpw/Cfsmp/xI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080070

The Lenovo ThinkPad T14s Gen 7 (Snapdragon X2, Mahua) has an embedded
controller at the same I2C address as the Gen 6 one, with the same
register layout and event codes, but it speaks a different command
protocol over I2C. With the existing driver the EC never reports any
event and the LED and keyboard backlight writes have no effect.

The Gen 7 protocol is taken from the ACPI EC accessors in the Gen 7
firmware (RDEC, WREC and QEVT): reads, writes and event reads use the
0x80, 0x81 and 0x84 commands. The firmware also describes the EC
interrupt as edge triggered, active low.

Patch 1 adds a Gen 7 compatible to the binding, patch 2 adds the Gen 7
variant to the driver, patch 3 sorts the TLMM states of the T14s Gen 7
by pin number and patch 4 describes the EC on the T14s Gen 7.

Tested on a ThinkPad T14s Gen 7 (LCD): the hotkeys handled by the EC
(mic mute, F10, F12) are reported, the duplicate EC events of the
volume and mute keys are ignored, the mic mute, speaker mute and lid
logo LEDs (including the hardware blinking) and the keyboard backlight
work, and Fn+Space changes are reported through the LED class.

Prepared with help from an LLM-based assistant.

---
Changes in v3:
- Rebased on next-20261208.
- Patch 2: pick up Hans' T-b. Kept the literal message counts in
  t14s_gen7_ec_cmd_read(), as discussed with Ilpo and Hans.
- Patch 3: also sort the TLMM states added since v2 (hdmi-hpd,
  wcd-reset-n), pick up Konrad's and Hans' R-b.
- Patch 4: pick up Hans' R-b.
- Link to v2: https://patch.msgid.link/20261123-t14s-gen7-ec-v2-0-3420a6202366@oss.qualcomm.com

Changes in v2:
- Patch 1: pick up Krzysztof's R-b.
- Squashed in Hans' fixups for patch 2 (added his Co-developed-by and
  Signed-off-by):
  - Gen 7 suspend/resume: set bit 5 of register 0xcf and make the
    power and lid logo LEDs glow while suspended
  - report Fn+F12 (event 0x19) as KEY_BOOKMARKS
  - ignore the EC events of hotkeys which also come in through the
    I2C-HID keyboard
  - check the variant directly instead of the two feature bools
  - lock the I2C bus around the Gen 7 reads instead of a driver mutex
    and drop the 5 ms delay between the transfers
- Patch 2: return -EIO instead of EIO on a short read.
- Patch 2: reword the commit message to match the above.
- New patch 3 sorting the TLMM states by pin number (Konrad).
- Patch 4: place the EC pin state by pin number and pick up Konrad's
  R-b.
- Link to v1: https://patch.msgid.link/20261107-t14s-gen7-ec-v1-0-f4a8edaac447@oss.qualcomm.com

---
Abel Vesa (4):
      dt-bindings: embedded-controller: lenovo,thinkpad-t14s-ec: Add Gen 7 support
      platform: arm64: lenovo-thinkpad-t14s: Add Gen 7 EC support
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Sort the TLMM states by pin number
      arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe the Embedded Controller

 .../lenovo,thinkpad-t14s-ec.yaml                   |   4 +-
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 130 ++++++++------
 drivers/platform/arm64/lenovo-thinkpad-t14s.c      | 197 +++++++++++++++++++--
 3 files changed, 266 insertions(+), 65 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261106-t14s-gen7-ec-297593bda0fc

Best regards,
-- 

Abel

