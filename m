Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929487;
	b=PsmhkkE445o9fqi/ZFlOMOxCVnfIGrspGsAKWxfV6TZ5DZufNeamo493W/DdKsdj9p17
	 kb3oh2/q/4BwLPWGJh0ncCLnVaUgKc/swcd0RJ1x1F7st7eoTmhIpKGakw0HolaY+lfQO
	 aCtSuB8ua/xh0sS+lWMP8+ImYbwU6/08KXgpdA97qx6n25Gvu+ksxbFRCZb1nAseAdm7K
	 h/BTD42wpPds6lPWPuCydpRXqFb1AJhHssW77/hnQRArqpNuBtK6l79mj/La9ESQBKKxF
	 fV4pGzn2lyEKdS/xAHt3K4t2D0WMzY72DrhRqIW/Rp3VHZTtZS8UjB7wPUjm7Ml0meg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929487;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Lj8cbvbc6vmcn/IB1TGADaQJ63LiLN4M4strxItKG7Q=;
	b=BG+2Z9i7s5flYPiLvdIc7AWVwNoBIq+Q/ULFncq/0wTH45CSAiSD9x4973qQ/iiv+6aL
	 kv+ROF6TxS6/hRWMKHTkHXmxd5ubqAxLUlxDaI8QVSegnoHNdaxibDL9fF05lIi0Ioz+A
	 0pEpttVyvJuF03vy1k6l8WSoyqVBhRfDyRN0SB84CKak5gnJyVOmZJKRQIarYpnKq+Kh7
	 KjE2Sa8W70TQucJa0At5lCJ5cj29656O3co2XS8HZ7fPB3wWha5klMjfXQ+gAkiem8lPY
	 iM5+dyYQYoQextEIk66Vv5sJu4Iz88O5EFWsSpE8MIcld+Dk0crspx5FKV2yvzrD5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vob3o2Z1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KITk+LoW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D85606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D85606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vob3o2Z1;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KITk+LoW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VT232289418
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Lj8cbvbc6vmcn/IB1TGADa
	QJ63LiLN4M4strxItKG7Q=; b=Vob3o2Z1DisPfqJt39NSe/OWvffYjcUx2Ud0rz
	9nwIxkSe4eGzp7wM+oL/2FUL6RfHN0KTeSqhQ2wWpxHCopCdOHblWIAi2Z5JcwcK
	/kh4xIMaXnEfcG9uSd78Jy9POlYmh3gszgg992dLSL1GW/B/UpZ04DiZ/FXXSAh4
	k/D6SEtg3xmzbC9yfg4VD64VuekhvU8X7gFNp0t01tyyYsSmzcI2oK8ImxXvRngX
	IvXrcbwSeFuo8HsqVEh+COHhGt5nU5tJMs5A43+hVpD027XdZ4jbESh8GuzlZnPm
	Waz+3aJRFGLGXZuqxiKmbWrHu2O4RarxEkJ0UYOZgqsSo5Tg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6j6xq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so484508b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 00:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929485; x=1798534285; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Lj8cbvbc6vmcn/IB1TGADaQJ63LiLN4M4strxItKG7Q=;
        b=KITk+LoW5CQXO2Aq6DgyaN+mSRL1oymJK8I2j8AaD4jSLQn/I0wyQrwHyYNyavENRL
         2CRp+dWJUQKzbNonfvN1UNF6IvTj4fiZ4X170tPrng28UAZYxlfPgGbzLHBxWI01MKSP
         gn3SQDDg+VAONqWP7xlTIsHxGDe0LzpJHSV484QRObtk9F6phCrXjbWCh8p9qjye291E
         GgkUEwfdR/JHf4tmo6t5C0WfLg2R5dOw4vQwq/IZxjDmW23KAOjCF2ijzwP0bc87tecF
         838rxiLpU50SbOaQKJbnnE1s7hqlHPEpnFMeG05//Qzdf2mKIph/KQN9zuLdIHpb5xSY
         u1uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929485; x=1798534285;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lj8cbvbc6vmcn/IB1TGADaQJ63LiLN4M4strxItKG7Q=;
        b=JfrHlB1d6gkz22Msj8dSItvWFDnaC/QqDu38ewhtF5FcY+OgWIj2Az659uqkRqhiEv
         fQpnku12XS9z2xrlL/JKMjCAl4ZGQ7vQMUztcTL7WyeUJvImG6WCR5/RHQ/F78+QBlyx
         waqxciCW2Mvzvql7tGOrmOa+ZdYZu/iOOt9ElfcqnBVc3NZMdDsANPy13zuWil56Tm5V
         3zHjp+OwHGe20IoAzZveCxaBbvmkV8G48ZIsT2Ahxur5GMeU6DoVV4p5xMbNU0BKagQM
         WhJuVBS3tnBS4q6iAaYkeveRCZsRhQEIJ4Aqisy8CPnnDE2JWx/uWHw7YL03sIBp2Ehh
         LKpw==
X-Gm-Message-State: AB4q+uGLdRgda9FNDLq4v0Q1JdXCuobS4TvITstOZ8+wNliN+cEGHr2u
	iLCUMFilBw7a16VFmk5d7AghPew2AScOA7xFs7EfQAIBfMGzAVV7VAURY2v5vob7CQ7epeiVrA7
	3TdGVGKLRXRZ0SgvOQef+avnl45ozJjhv3xlEL8UXqyS6p9RPDtzkg2g5Aswp0twO+oJS
X-Gm-Gg: AZFdTZeiIHcP5hmtzEUjax0GcA/V1leI1kW5xizup8Sv3aCCdMjmhKWce+8rmD0HKV5
	bxlBjW4jhfIsKrShdOI1M6ygpF3FGwZAMQDeYmA7QbUAoywtjchk0S3EdnG8uhhifINyjOaat/t
	xJ29f5QYII0dkyeDgjq+D0rqPpH2q3gtrwIazKo/KFZtvNe4ZIReP0qz9GGd5hKf9AtiFaJOyAs
	jkCb/A6TzOy91SOanJBJQqIpZscSpiMC4PalDaGw+A4w1aXn+WCUMOtPvA7ER/UD7pxGmUZxMXw
	Ii9g2ML7/2Z9JOHWHmPz3sMj/p1v+Uobyp0OHcjrWedavj4DA8deBJwV706PCZu8Npq8kQ3hZ4p
	j7vW2jbrnqnXptwRXB2GE4YE3DPMy3MF4VHGLxsY3WxSuE8UWRfS6F+COAmMrukq+AurXYRbYmC
	X6/QS0v1gOK8sD/Q3NDIma01z2
X-Received: by 2002:a05:6a00:27a1:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8f274c0c3cbmr1408109b3a.2.1797929484550;
        Tue, 22 Dec 2026 00:51:24 -0800 (PST)
X-Received: by 2002:a05:6a00:27a1:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8f274c0c3cbmr1408075b3a.2.1797929484052;
        Tue, 22 Dec 2026 00:51:24 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:23 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Subject: [PATCH 0/3] phy: qcom: qmp-pcie: Add vdda-qref supply for Nord
 PCIe PHY
Date: Tue, 22 Dec 2026 14:21:16 +0530
Message-Id: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAQ6KmsC/x2MQQqAMAzAviI9W3BFVPyKeHC2ai+bbiCC7O8Wj
 wkkL2RJKhnG6oUkt2aNwcDVFazHEnZBZWOghjpHRBhiYjxXFbyZF7ySbNh7bhsZNudlACtPk/r
 812ku5QNlmsnfZQAAAA==
X-Change-ID: 20261222-nord-pcie-vdda-qref-7bd40e8f1be8
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=1699;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=6vxcw40OKB7n0BMNz9QG3NifiPavvhDIu+DD5T3SgDM=;
 b=pj2hiDESURK/dJIZOQSpuNpiSAwg5+KDfB2OKpDH4OVe+/vxBvqmkaHK/ZrL7Eyh+ntZnX1DS
 q77SSi6Y7zJDtV22Uzj1TVKoaGTTimI739/R9UPHwv5pbvlLdgxteHq
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a3a0d cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=on1cPaJY8-k0UdQV-yoA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXzj7boakDkrcB
 LAmmTrg7JscFynzEx+TUQF7bTsp7JMYxZrZR6wUm6p25V2sHz9XQ9NYPlt90B5HtSITOCak9Knu
 LjHxF3/cuB8NqvRG3vaDeKtOFbl+wsM=
X-Proofpoint-ORIG-GUID: B-4yh2D7g2UJklA-TVj4Ipwl_1XDffHH
X-Proofpoint-GUID: B-4yh2D7g2UJklA-TVj4Ipwl_1XDffHH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX2griHoiou1N7
 D+5rDe5NzcC0JawKAEsrx51JQMB9cmUoHBOo2HZJTXxfHY0e41mg8j2vAWrTQH9VxZaZwVqX/Sc
 j+srJ/m+AJniELm/XEun8AEAfr48YYvcUhR6qR1QRXOFXE17fVWG1tvO2r6T59TGDgQN9Pe7+cc
 2T/gIjwWUd8t/Z0qiuvIx8FJx0xh/GP/RvHhMLEUI9pWqtqGg77uTycBTKRvdQowH47q4VacAL6
 xMMAYflrwo395NIsJtI4cmHcZOAjTbsJhvzCMlXXVca641M3EG2MdG/B6yG2pbw3qgjDA9eBLOb
 HV4mHM1ZFdEBQMcCDP8dYbtdtautrWhg3X6ZJHir0BJG4bYyXsWS1EldPVhsiD6OBRArAUn7Opy
 8+jiDGst+ikvXmnulGzkIUK/ewJX+o4BpwgHFVtKfAU1vvpOUNr/ewH41LxyuG32q+Zv9yxKH1X
 HMOF8eHENZkol+dy0JQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220018

The reference clock of every Nord PCIe port is routed through the shared
  QREF (refgen) block. This block has its own supply, vdda-qref, which is
  separate from the per-port PHY and PLL supplies. The supply is currently
  neither described nor voted for, so the refclk is generated only if the
  bootloader happened to leave QREF powered.

  This series fixes that:

   - Patch 1 documents the vdda-qref-supply property in the Nord Gen5 x16
     PCIe PHY binding.
   - Patch 2 makes the QMP PCIe multiphy driver vote for vdda-qref in
     every Nord port configuration. The QREF block feeds the refclk of all
     ports, so it must be powered even when only one port, such as PCIe0,
     is in use.
   - Patch 3 describes the supply on the Nord RRD and Ride boards, fed
     from vreg_l2e_0p9 like the PHY and PLL supplies.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
Hariharan Sreedhar (3):
      dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy: Document vdda-qref supply
      phy: qcom: qmp-pcie-multiphy: Add vdda-qref supply on Nord
      arm64: dts: qcom: nord: Add vdda-qref supply to PCIe PHY

 .../devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml    | 2 ++
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts                    | 1 +
 arch/arm64/boot/dts/qcom/nord-rrd.dts                              | 1 +
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c                  | 7 +++++++
 4 files changed, 11 insertions(+)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261222-nord-pcie-vdda-qref-7bd40e8f1be8

Best regards,
-- 
Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>

