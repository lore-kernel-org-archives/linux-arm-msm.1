Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091766;
	b=tOyRt1GW90cFQal3Lr91B6eei6R26lK6NqeXCRAQ3ud8aeGbP+jwSRn+1vjWJLBsa46Z
	 wJpg00kUgtnDp2o3PLegSVdZqcJfV+37cbfMcdRIenOW6/J8X2OWMOnZeAnw/VHsBpw9K
	 Nz1wqSqOexUBZIVRTBBNDUPiZaccCtbT79tCu+7urIU90XKSE5aAm2jFSHlEOIfbEFCe2
	 bGkJAZLC+D1KEZaAKPBG/7TW1oXwCRWlsXyKHb2lTNhaIFt7CY3yWhhqWgx4SS5VvfVrJ
	 mXW7Ht7+4Ee47aGYxBwYPZwK+IInyYU7A1ewIR92BnPa/hoHtfnte6S7W+b85dCz6EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k7A7uFl2ItjG/KKHMyngplC5NNl6tC2HpaXAisFAhIY=;
	b=hqCIkzFlKR2YnxleNGwKxKbOoCb7Eqymzh2hY8/2n+ArfJF3V7RZnoGuTk/6MGJqUZ4v
	 44i6QGAGkm+YzHkLPUdK2UjXjsBqdwjgI9r64fC/wyP9vaKTSzNekCe3df7LpOYA+WZ8j
	 wTVA28Hr1iPoFoaZhC2t4YZg1Qo9zTPwOp7IvkYULTSv553vfjVOO6dcC38JdR07X9iDe
	 ewWtwBgyXI4fHfHYdcLy+DJiZfVeEqZBERPbkqB0yExlYrzIHJCChBV/ZzNOuaatUxkYb
	 9djkjk6FRIfoB1WOr4yDzRPNiampOw55cq8paLSpFDOHdJ1UbFcQnOGnLDmlwgvh7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nU3Yp1qH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzLwiO44;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69970606A338
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69970606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nU3Yp1qH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WzLwiO44
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SOSw3860140
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:56:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k7A7uFl2ItjG/KKHMyngplC5NNl6tC2HpaXAisFAhIY=; b=nU3Yp1qHzpL04Evy
	SEdXZHfoaWHwNvvIKGyLY8xxW4jasws2pbhEt+OiJuaiUUNpP/ps7lRUjFd3JmOe
	no/Eqwsgi+I4ZxI9TLuSmskPcO3Hm2V3D7ihYlc0rYmyPh7iubYEOV8ZWofM4Nos
	x/NP5pzyXIXgfVzn/Lfjqzbnvd/pM9NpN8s/ZcNSeDO0mLVpnlu4G1TIllOOeNIB
	2P3ZBbJZcIMC6jugbhESkGsn/eMzqhRwrBUTAc495qpJz4G+1P6haXllvreb5+Mv
	MSy6IvingTJ6Ymhnf9b3pzqxVO40QKQb1puiIdysmbeg5Iw13yOb9B5/HkpeGLA2
	cGD8Mw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2hews-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:56:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa7b42477so4169689eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 21:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091764; x=1798696564; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7A7uFl2ItjG/KKHMyngplC5NNl6tC2HpaXAisFAhIY=;
        b=WzLwiO44IOf0JAOzIcQR31T7eHEv9yZ+UzhFklhNNd9J9GmOJtWiniOKdDKKhBOib5
         LnmULTuTgGg7KH3dMF2C24DHmltVk6PJHU/gsoSwX2/4G+Mgq5cAQEftSDcaObXL/Jt8
         eEF9Qul4E44RzXF8PFXh8KbIRxvVOzHuCM98EVxcPURznEqzbcWOvjDwbv+YuVVHJ2hI
         MC4oVqHHjujJOpXudAL/aj3PQB48G9HR2KtCsK4OWN1ipNnw0CnnqEWqpzNZ3eL6FIlu
         FFWBxj/3K0Q23fzYDyUJvKBiQlWUnIKkILkLV0A1ydzUQ2DJ7pA1yvgmyomZBW6S6EmU
         66hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091764; x=1798696564;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k7A7uFl2ItjG/KKHMyngplC5NNl6tC2HpaXAisFAhIY=;
        b=drqwlIQg58/jsyTVLUG9acGQBp7PS3EBv76YpI0/WqdB12ajJztSyXMPcgshZ3gQoG
         Atj/VY6dI1RfeyqCn0ej/iznURF60ZatARdDVkO7NHYuFUQltAQBRyEnqF75qf8F0sep
         E5XR8Hylzez9cxTLSCgm1NLyLfRBrVKym9IUzJ+xdkZySsdBlATOuaKsy7p2d5+QDDQV
         ufGy2wBTr+EKWcDeY4rkdVEB8F/3WKe/nK5YP1XF7BZf8O5JvKhxfLP0BXwdaubPgSGT
         AFjCWwZH8J17wJOVKl46HNpMjFBD7CeABCEXlI3fJywIVNyp8yPqS64dxvhGjf6iNoqZ
         LYJA==
X-Gm-Message-State: AB4q+uFxtvph4+XOdiu6/MN+xKtyi1GO6fHAEMhFKxvkAO1224tdDDk9
	13dRIbgE0inp94bC4nVzGQOZ0eEO/4UfdakHBqKk7278o/U7+rftGnbxBB3J2pC/Ksakucim0gs
	LKVjMI0x06m16m1qAGco3rRWVyFPmle+5TaFndip0SQkIIkZYccE01JPEHeV8vYxHcb0P
X-Gm-Gg: AZFdTZep9+tv/yopiTF3UXJfAjHLXS5unJYTyyDENNhEvsbLDi+SGt3MCJk2aBcl85u
	GBp6JiDoUikZwg6FWOtxDyqWNs6WblTk6f4DTaK3nt/TH65WO3rGG9UQqDYNZewIdO8ZlQ5xvK4
	kguwn1hPY9oSGwgFc0Ls/1bOpsPy3HxWA9dNg1BGmre2ke/3X1GmkIjvxAuVGXoWlANC5Iuh5a/
	vya5tS7DIi41FKutGEO0RwG3SlqgKWlllAyKrs2Uyk4KbhdP0HSplwdSCbP54ccn90Hincu1bV4
	2K3ikKOkpwemWSjajwERSlMLbjOu078pcz/YM9+y1XLTmNoUqMhPs9Fab/QX/4PD9ursGpScauZ
	877wxWQb+mAtkp910A0jSQeColA98juOnZVNCZspBhWhZNCuWRw3oZJiKgsNonVtdE8pxDvz16y
	lLw1H2sw73zWhYqg0=
X-Received: by 2002:a05:7300:6115:b0:38a:cbdb:36a3 with SMTP id 5a478bee46e88-38b278d06eamr10430240eec.15.1798091763887;
        Wed, 23 Dec 2026 21:56:03 -0800 (PST)
X-Received: by 2002:a05:7300:6115:b0:38a:cbdb:36a3 with SMTP id 5a478bee46e88-38b278d06eamr10430197eec.15.1798091763282;
        Wed, 23 Dec 2026 21:56:03 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm51160905eec.9.2026.12.23.21.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:56:02 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:55:50 +0800
Subject: [PATCH 2/2] Bluetooth: qca: add QCA6595 support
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
Message-Id: <20261224-qca6595-bt-support-v1-2-a03ed9e00cf6@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091752; l=6282;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=rvpe8l6az1LJPTHRvnRTKq3ouvqK8vKB3LwvpItz1Tg=;
 b=XM/0cdpT8dPF4ogpivU9xvNACwfWgnljkYlFGQ8zZt+H006PelwTyUgIycfJUWXBbrzB+FBgR
 FCvlpG2m0bIBP+WwVHay0YyafCN4DPlbmiUIBl2x7lS1SK607DZDIsz
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXxaeHie38fxcR
 s/my5FnxLiYaOeKOgZdAQB1X4Ogvfxfrm73VvPIxM6B3ueEoaNo6eZHiwMnMjK64eGDdfGHsoRi
 AUsPBd/VAWHZD4UYNh6jSI3cAaIdV+MutKwJwry69RIDxLdMtdRup0g4eYrcymvU+3sltIu+pOM
 KIgiV4fvIBKrjOsMY5AY1XkikiApvFEzz46jvEHXf1Ags/xhbuN8FTKtiTpBbeZlVhwiacFzhuJ
 sHp48FzofSOyFcLpx8T01XJ0zLnydthQOvZy1RRHail71Jl1krU/BHR3x75weaZWJ1b5WWdMnbK
 5PTbwd75JcocC7pgJmOxmsLLnofeFkj+xK0j9XBL3P0EIoWkPksykypKrT3fQLTRvaiAgj20OO4
 6Q5a0eukU9p5UwFcs9vTymOmBVCrZvFcUb0GqoHUd2zQiFKQ2KmKBiFZMACr8qLMAsWTJ0RHyhb
 CWCuUyqoRwla0bg2pFw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX62E8m+EANBGC
 IIgw9O6RTqyoapj1zXDNLWoxCPfwsiwjbu6R2KqvA9HDZ5NX5g26LXPs6Yfvs8kSgThMeQaSTXv
 TNcSjDsHUYMFc7Aa7NKnM0ifVpmCBaY=
X-Proofpoint-GUID: 3DR3mTw-ro1FFveEgNp3qkTzBteoeOgy
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2cb3f5 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=hEvFiPB85x_SHy8LEmMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 3DR3mTw-ro1FFveEgNp3qkTzBteoeOgy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.

The firmware uses the "gn" prefix: gnbtfw for the patch binary and
gnnv for the NVM configuration. The chip advertises wideband speech
and valid LE states capabilities.

Also fix a whitespace error in qca_power_off().

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 drivers/bluetooth/btqca.c   | 14 +++++++++++++-
 drivers/bluetooth/btqca.h   |  1 +
 drivers/bluetooth/hci_qca.c | 21 ++++++++++++++++++++-
 3 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
index 2b186de8f64d..428c21f899e0 100644
--- a/drivers/bluetooth/btqca.c
+++ b/drivers/bluetooth/btqca.c
@@ -793,6 +793,10 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htbtfw%02x.tlv", rom_ver);
 			break;
+		case QCA_QCA6595:
+			snprintf(config.fwname, sizeof(config.fwname),
+				 "qca/gnbtfw%02x.tlv", rom_ver);
+			break;
 		case QCA_WCN3950:
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/cmbtfw%02x.tlv", rom_ver);
@@ -860,7 +864,8 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	/* Give the controller some time to get ready to receive the NVM */
 	msleep(10);
 
-	if (soc_type == QCA_QCA2066 || soc_type == QCA_WCN7850)
+	if (soc_type == QCA_QCA2066 || soc_type == QCA_QCA6595 ||
+	    soc_type == QCA_WCN7850)
 		qca_read_fw_board_id(hdev, &boardid);
 
 	/* Download NVM configuration */
@@ -886,6 +891,12 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htnv%02x.bin", rom_ver);
 			break;
+		case QCA_QCA6595:
+			qca_get_nvm_name_by_board(config.fwname,
+						  sizeof(config.fwname),
+						  "gnnv", soc_type, ver,
+						  rom_ver, boardid);
+			break;
 		case QCA_WCN3950:
 			if (le32_to_cpu(ver.soc_id) == QCA_WCN3950_SOC_ID_T)
 				variant = "t";
@@ -985,6 +996,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	case QCA_WCN3991:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		/* get fw build info */
diff --git a/drivers/bluetooth/btqca.h b/drivers/bluetooth/btqca.h
index 8f3c1b1c77b3..51acd279d582 100644
--- a/drivers/bluetooth/btqca.h
+++ b/drivers/bluetooth/btqca.h
@@ -155,6 +155,7 @@ enum qca_btsoc_type {
 	QCA_WCN3991,
 	QCA_QCA2066,
 	QCA_QCA6390,
+	QCA_QCA6595,
 	QCA_WCN6750,
 	QCA_WCN6855,
 	QCA_WCN7850,
diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index 7b4a5ac4f473..cb877da9be26 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1389,6 +1389,7 @@ static int qca_set_baudrate(struct hci_dev *hdev, uint8_t baudrate)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		usleep_range(1000, 10000);
@@ -1477,6 +1478,7 @@ static int qca_check_speeds(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (!qca_get_speed(hu, QCA_INIT_SPEED) &&
@@ -1521,6 +1523,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3998:
 		case QCA_WCN6750:
 		case QCA_QCA2066:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, true);
@@ -1561,6 +1564,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3998:
 		case QCA_WCN6750:
 		case QCA_QCA2066:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, false);
@@ -1910,6 +1914,7 @@ static int qca_power_on(struct hci_dev *hdev)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		ret = qca_regulator_init(hu);
@@ -1991,6 +1996,10 @@ static int qca_setup(struct hci_uart *hu)
 		soc_name = "qca2066";
 		break;
 
+	case QCA_QCA6595:
+		soc_name = "qca6595";
+		break;
+
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2033,6 +2042,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (qcadev && qcadev->bdaddr_property_broken)
@@ -2067,6 +2077,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		break;
@@ -2166,6 +2177,12 @@ static const struct qca_device_data qca_soc_data_qca6390 __maybe_unused = {
 	.num_vregs = 0,
 };
 
+static const struct qca_device_data qca_soc_data_qca6595 __maybe_unused = {
+	.soc_type = QCA_QCA6595,
+	.num_vregs = 0,
+	.capabilities = QCA_CAP_WIDEBAND_SPEECH | QCA_CAP_VALID_LE_STATES,
+};
+
 static const struct qca_device_data qca_soc_data_wcn3950 __maybe_unused = {
 	.soc_type = QCA_WCN3950,
 	.vregs = (struct qca_vreg []) {
@@ -2329,7 +2346,7 @@ static void qca_power_off(struct hci_uart *hu)
 		pwrseq_disable(qcadev->pwrseq);
 		set_bit(QCA_BT_OFF, &qca->flags);
 		return;
-        }
+	}
 
 	switch (soc_type) {
 	case QCA_WCN3988:
@@ -2341,6 +2358,7 @@ static void qca_power_off(struct hci_uart *hu)
 
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 		gpiod_set_value_cansleep(qcadev->bt_en, 0);
 		msleep(100);
@@ -2892,6 +2910,7 @@ static const struct of_device_id qca_bluetooth_of_match[] = {
 	{ .compatible = "qcom,qca2066-bt", .data = &qca_soc_data_qca2066},
 	{ .compatible = "qcom,qca6174-bt" },
 	{ .compatible = "qcom,qca6390-bt", .data = &qca_soc_data_qca6390},
+	{ .compatible = "qcom,qca6595-bt", .data = &qca_soc_data_qca6595},
 	{ .compatible = "qcom,qca9377-bt" },
 	{ .compatible = "qcom,wcn3950-bt", .data = &qca_soc_data_wcn3950},
 	{ .compatible = "qcom,wcn3988-bt", .data = &qca_soc_data_wcn3988},

-- 
2.43.0

