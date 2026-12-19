Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644172;
	b=FKrI6gPE6rS0nMsyjVDEFS4Sgc4asTX6Dj36m3xKzNHzKuKCLlA5u962C0pe0K43uLLZ
	 n11gd71vYnWnAEj0OyldvD1lYGKg18ekO5J76zxtWOAu0TutHp1+cJf0peoSXEoeFFbI1
	 rKbqGxj1e0feWORnQz4ou/QoNCGLtqZqVssil5o9GfcCqhFflN3/2l31e0vFiY2vJB2TU
	 5fRZIXjJemIyt6KBSjBDHG6HxpWmaFn8zhyILJ5G0j6VCOhl2i+XkjNq6c64EngOE65fN
	 L5TTm1p8fs5zqakM3Meh/+OeC3rO2wPV1bFMlIIl7QL6uhFnfMuWHan9zQx+rikUqIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
	b=RpVGh4SuiMTVz69P2TdbBHrKg1hb+zQXnPC1xpoIfiCwvc3VrFTzsL4tbNOpsAPe2r0q
	 Hm5kLVXguF/CIevJqwuxtqNOWD0wDeOHZZj8VB7caZUl/qt21uBXr5g3DjewzPd0mXYCu
	 ncicZ/14hsgSIuiQ08ubU8zONChse9h5ALyb0cL8wjxXsJVqg7cgmb3xZeO1lwYqpJdyw
	 E/3z7+7kNaaO3YaBZw5caBoLd4nztZvyp89I7qH0lhVwA1j1EcK1i2S/7uo2PY29N1LMD
	 nokEPkBmW+tSzMxDwXg2MFl8pXQ4AVgItMbziAZQ8QHxatw9r9XyQbJG3Z32ZQO3frA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwSK+Gfe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hn2lJ4HP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C0C606A32D
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C0C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gwSK+Gfe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hn2lJ4HP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR6eq1770593
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:36:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=; b=gwSK+GfeW1JGU82I
	tYYZZd9fuSFMJkI3jMaFq0Y0i08Cu4Iuk1VKRC2wqj77noB7DufTkDZtr43iOLPD
	LnjHFns6TAf5F1hCJYxfvHNUpBi274YbyWqgKNh98qfuPs3M37qPvKnwNnmNU0NX
	26jn0YmoeDomHPz4658wyC5jOxDdOWqAqwRfQJBo8a6s0vPPfHi9zjgwZhoGYXwu
	qxxpd5R3uhk6zto0pmtx46759p4GXLAZa5Z6pHkaP/PVduuXPYGQJlKOiVMEK+E0
	Qa3SgTwd6yIb7HdG9CWHCqFFCvm2QvTAR+dosRUhsGLa64KJ/Y6T1Y+PvExrTy3E
	MhzkDA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e2hbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:36:11 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1b324c797so1456590a12.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644171; x=1798248971; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
        b=Hn2lJ4HPO5e5tgub+f3RZuv89Wq5CBze2R0v0jVOMlcR2Uzm6bMGvqEJlwlWbPs2VO
         RAeddRFRDm0VtOQWdRpZJ3TDPR1Aon8ApQsA/lqxN3jUzmtwMZumYS4nmOWjVbLIiabL
         zGVtqVHvbd7Nz5yPgD/BEF0FbzuEHm3Msz5cWmpVzCwge0k2O4qKYaR8P3rz1wZ8qWqx
         lriX8Sjd3nSb3FsllXlojBWqj2+PlbXiAn9nYRx17oIdFgPl3bJwqTm4OfYjycLhgszf
         vXDQShEuddKorSu4gEwQODgmcDCawnamP8q/fPeQqwunmTF14ae+uXwpOt5FD6x3+XET
         4m1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644171; x=1798248971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HH9AmYstaccK4+YI2/zSicDDUor+dW5NTOy3W1E2C/A=;
        b=r48wKVa2AAJzWBocMEiBJ1Zia6vfrRPTG8RQwDq0QN9MAgic5vE7lpVfNyTgVNekep
         gqS3bLLgEx8HIzaOecmgWh1DMVI24otVFxyzmfzfKSDel3vJJV/KNzPMOUZJMBe09V83
         Ob7/oKdUxFm6w6Bgv/myg4TGPpICm0Gi+qk4W3EISJfIRRRbz/jWE+SgL7E6LUVTpzWv
         iL/VSOFYKPQYGDn3OIFulBEgurWcF/lmc2IUKjCHY1CZORX74Mg80ck+DyqjYvDqZFc5
         1mHt1DQ81aXmVSFWn1/1OvbM9cfe/DUkY/vLuROF5ofdaQtE2BCXjP8OFUjVpv0G5iJg
         07RQ==
X-Forwarded-Encrypted: i=1; AL+hErHhPq6tq2atMXSQ//2qOYh3oP37KJ/sNRqY+13Q6GdF/ZtI1aAybSU89GXk4YTDIh20tRJ/Fqia8P0/tV3e@vger.kernel.org
X-Gm-Message-State: AB4q+uFOcU5t437t4U4m/dWT+i3SHaWQyZYaALjpnIXPZgn+0Go0dd0s
	wDqOwpqNYVs7eHsoI6qW2TC+9AbbpaMDjp+Ges6d2HBTPcCAnCL0Y7XjPlTJguAJocPe5Q55Ehp
	AA0dv2OCGpbuGRDs1vSMURbK2bSJmYjdK3i0KMNam+vSfbosW0pTcyUCCcur9KjZpkg8F
X-Gm-Gg: AZFdTZf1rRvp9BKrIJ+eH3u0SknfKNqieYrOFOPzYWdKc0pBXfKfHk+SqW/Ealw7wAI
	53ibTQN34jUwv4IBjWtsC5mOsPAZBu3PVK/3dSxXyXG95RvzyMI7VOWrzihQoGZpuMae17oJoyK
	M+nRf02LWIt3XigIPFh9V7gWvu7OEPVFpHMYxjiGN4XQhKc1O5Gffz/CwvMsnRm2TrQ/Wq97Jpv
	qd3poU/BlRu0VgXnrOTUfHHJQHPtsADT/uJRLuh6zterYg9QgiCJNmpmPacXucL1siyklHo3FpL
	lTwipsP+/m0APcmCrsqNCDxEHogl467l/be04/UlnBHNiPgpV+hvtXe6qo6nnr63l2MMprQDMgB
	A9GUoRAnKgYAX+yl0Djdle5x8xXyECuDsQN1tVl2W3R/6Ho6iv1NOzSqMtg0ZJDCtfmk/xnT7C2
	LHBIBdxJ34x2ZQAv7wc1I=
X-Received: by 2002:a05:6a21:e086:b0:41e:ccb4:2c70 with SMTP id adf61e73a8af0-42cb6e9ee07mr395164637.63.1797644170583;
        Fri, 18 Dec 2026 17:36:10 -0800 (PST)
X-Received: by 2002:a05:6a21:e086:b0:41e:ccb4:2c70 with SMTP id adf61e73a8af0-42cb6e9ee07mr395119637.63.1797644170006;
        Fri, 18 Dec 2026 17:36:10 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:36:09 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:48 +0530
Subject: [PATCH v2 12/13] bus: mhi: host: pci_generic: Add support for
 Qualcomm Nord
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
Message-Id: <20261219-nord_ep-v2-12-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1763;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=eC9/2oEBPtJ9EcM9vEQlFBFtczSle3VZsxtEMKxaKz0=;
 b=8n2KBVtsSMV9oYdzuQc9Aa2RdSlGC+eDV0vBUsTC9NGeebmvb+Ga5yTDeiE5HS0tD6oA2xHs4
 d17dbJyo8emCQBWDJVqxmRdQNpgGIsDhULBDTQZxATDEMxfS/laEqbI
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25df8b cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=Lb0v6K7ttqxKYt_8ejUA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: QVQJtetoNPzFD2BEYs3cEEATjDNUXZef
X-Proofpoint-ORIG-GUID: QVQJtetoNPzFD2BEYs3cEEATjDNUXZef
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXwmjh5d8MpZyD
 jQqxm9zMIb3Pl2Krk8jGpSvM5muucrqT717ZYpgUbFc7RtpCXD+gBk1jZD4jT+6aG32DRVJI35f
 kbXXWSw8d/wUiR5PAMFlX9H2MKqWl3DQyXDtetDj2rZ/kHz5toy0pTSbHor8rc7hwi1IkXVJz5E
 KouQwO/OAYC4o6IP4eoNoeftcF2poUoOs51Ut11M93uhWOcPnItBcv3l0U9BWrQIqivuUb8FIVa
 NxEfYdZN2xMsQHRy+b3Jr9E/uMSQKwES5X2WxS8PE4Y6E6oDzfTQmoXBo6QBzEmAIapDUM2J1zo
 OkkygTa4z6Uwzityx0hT6viCZKJvdUyyqdVKPvlnvk1kNb5GDoFsu6Z8qHQymRLnDLkEL+KhRwf
 ql0oqpEuexkgUt+MWFALy/NvuOp/XJybJTKkQmSvkMOiti2F/7H+MUZrqlwc1JwHhyaCqeGab7m
 KBUhjLC+sBH84XKnJxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX99JtFkgdLXWu
 eymHyxvJrEyVsyJyHEK4Lc6lLvw6bG2FkQwvIt7J0f0BB104Y+MGXFH/lDyDlpqmFHu8XrgPtvX
 FerBlr8ZGGldS9XnyN2JbiQOhSvU5mI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190006

Add an MHI PCI device entry for the Qualcomm Nord endpoint (device ID
0x0142), so a Linux host can enumerate and drive it over MHI. Nord
exposes the same software IP channel configuration as sa8775p, so reuse
its controller config.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/bus/mhi/host/pci_generic.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4aaa014..e911f4b5a98e 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -383,6 +383,17 @@ static const struct mhi_pci_dev_info mhi_qcom_sa8775p_info = {
 	.sideband_wake = false,
 };
 
+static const struct mhi_pci_dev_info mhi_qcom_nord_info = {
+	.name = "qcom-nord",
+	.edl_trigger = false,
+	.config = &mhi_qcom_sa8775p_config,
+	/* The endpoint places the MHI registers in BAR 1 */
+	.bar_num = 1,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+};
+
 static const struct mhi_pci_dev_info mhi_qcom_sdx75_info = {
 	.name = "qcom-sdx75m",
 	.fw = "qcom/sdx75m/xbl.elf",
@@ -977,6 +988,8 @@ static const struct pci_device_id mhi_pci_id_table[] = {
 		.driver_data = (kernel_ulong_t) &mhi_telit_fe912c04_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx35_info },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0142),
+		.driver_data = (kernel_ulong_t) &mhi_qcom_nord_info },
 	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
 		.driver_data = (kernel_ulong_t) &mhi_qcom_sdx24_info },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0306, PCI_VENDOR_ID_QCOM, 0x010c),

-- 
2.34.1

