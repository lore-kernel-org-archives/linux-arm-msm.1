Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100200;
	b=0oRng1m4G6Br7UdYx/vwxUpip3cACk5VB4+NUO0gh3E07kEQnTvYWwcrpQVn6tkkGwZV
	 WcOhTIiSHkJpz5DVcGr9/NoyagraeuoSlWZAvCbWC8uYkOjAwzQxwymVsS4O/Z9lQlHaw
	 3EAiJQ3Zd7Sl7LlFSqaELo22/MY8DRQkRqAM2p10ba/F9hgDXyaihEyQnVEMIgfGrHgmU
	 H2BqJa9ruRE3iRrCSM125OrO4evXz96wbiDTAU2fUojRTLBtllU/1V51tY8ZOziCSmgpb
	 bFLixScDjHe+fgftstAZf8ztms2OG3aXuAA6P2QWNK2hqn+sSIxADKIMP5TlHRXznUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IN+8K9tNp3wxF/vZ7W2qev+UPcQuGDkIT/53KSPnzWY=;
	b=MkQxkvWvPnLxuw3cSuPvMDR7QcQvM0/DyFU4eAHIZ0pJrNN5xY7DHt1pmnp4PYuOUkBC
	 pDnbaOwRQbjom9XvLAWI/rXEaxLsD8suxaEif82a/dkQA8kh+zLRH1iakEoBTB/kln3f0
	 0Ql0TRlEwfUfBg6dGy0rySzwbfWoUCLjQ96NeZhv9Y18m3tA3zdFA8LYSflID1IJfWIWt
	 VnX3DCjXpx1LhGFCmr+r+64WNAl9mWkm+D2VWuy0A6zhTGKwSlL1+Dlk7BLZpj3A1FEqL
	 UOymrEY0xCKmCvBX5xD6vCn62rLk2pLJIr59dGxJiyrIo3hhnVbLjARliDxop2uwVZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VnFtTJMb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFJOEHT8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DE9606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DE9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VnFtTJMb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFJOEHT8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SSeM804766
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:16:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IN+8K9tNp3wxF/vZ7W2qev+UPcQuGDkIT/53KSPnzWY=; b=VnFtTJMbuDFOwB0A
	onXgxyiNPccU9F0Uhq1p63Nljral3d0ZcAZGdIEF0LoS/4ss7UakEZlRHKBeIVdC
	i1zWX1EDXdwu3+XCF8dzY4AtAmbsOQy0wdLx9q+7uX54eSqusEJXUwnuoin3mF3m
	d8FehrThZ/4uHa+wG3NXfYu0a0heAp7J2lSexryMIOf6fkyMcBs3hOV7qkhaG2Nu
	1pCFtQJzsP1IJiBzlKvVexbVgmsl6IoIPu8kyC4rcXd0GaLyW5lCPdraCG8/CsaW
	zJUDS/InkyPjc37vazLHscdhccw91z3idQhCtFZvvkYpBw+PB/R2qlhyoV9P5Zbk
	jhGgRA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stc684-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:16:39 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa8523538so2824746eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 00:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100198; x=1798704998; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IN+8K9tNp3wxF/vZ7W2qev+UPcQuGDkIT/53KSPnzWY=;
        b=UFJOEHT8OIDTtYZKE+RcN72tDUJSmSyuJg33+Q5n2IzkYNn33jom6823MJp7/DLHUh
         Vi/ADPWE+oQvjGnKrCY4s/7QSyWJNsJ1k+i1kIA2n/YhFLfNz9pKlZK9tg43PvSnwizI
         gSdDJHS/PtDs1A0Qf2oxmawU8nKz/Z6keKa1apRICl7Kzg+d9WF2rlkLCLWRC2ugQYxm
         +KRBwsHaW7/jNfvYy8dBk3K/mQjTQS9kqqntoeBnzplhzFzmKGAICfq/xp8o5VQOWGHu
         HhNqZ/w2Chj8hAfr0zQjGLn6rFqTw7rrhoZWtU6zpDb423CVfDb3QTg059wj9MDJBku0
         R6cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100198; x=1798704998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IN+8K9tNp3wxF/vZ7W2qev+UPcQuGDkIT/53KSPnzWY=;
        b=IMOB6Jd+EQ8QW20g4f96p+5ucZOAFp5wdgrKb4h0a9Jy9e7GbjHCMdbo7Hn0cm2a0K
         RGJ1iTvgJg0lYwXOfYRUG6mI+Mdw+eW6M6/eNOxwwbQAkTzpYU8Bg9bbLbEhCtYupH3k
         KrG/k+FtAbjQglH5xsSF74zCyDlBoRZZ6luJZDw77kNVYn1/A2QPY+lNPR2RxdVxW9Z9
         4UPIj4Qcqgjp+fcRxi5arQ0R5ndSnMtIn11cwpfvP1KAWH1Yx4rtQnkZGxb4quXxvyJB
         89DvuNi/5FbZJaScRn+fbqXJ2fnUzQC4udngb0zh0afSQS0q3xtzCwGFM8+/iPv+OSnN
         34qA==
X-Gm-Message-State: AB4q+uG3wHLOLxHJyV7tFu+HvjjekqNC8BfFfX1eUAbV+FCoQAcimGHP
	LJnZH6IgWHbo1aET2/JQ29IogebLFSOJ+xptKZcGiu1KvNhTekMoP503U95kcBlb0aFOlRUau55
	YmUDoZxrTq+Ti/TrsMhevd5iOeUDnNb7q5emeFh8eyAbIb+Q1A0RZQ4zpBsLuNZznY/e0
X-Gm-Gg: AZFdTZfP2b5MrigEG0lyCXaNkVt8x5lqIf8o5J0o7HscO8e2fyfQX6BMop07bXLIPUz
	Ac4Ln1GhSdFWshYv7DAGsymlYTkNpLs2UBkMpFKIJqhweS+55qjUdRatGgSn68irrxMO3sJlsr/
	94CfaD/7azOCoNYUibKswyIKStznMBxHonBmrMDL9g200nky+waz8gR5N1yKsVqVwLAabTAbLMs
	v9Zk+wnFenJx08XPAt9/+lSrvNPKCN3SlMrmjlg7mMFS6dHTmpUTDvo6pmrWCuVyrTIRVQmC/Gb
	iIsL8M+hLqE5qH3rD0A/RwYgDpxmLQv2nOzuyQHfv6gtYFUcovcz8RfXW86T4trtq9yHc3ahgsb
	NWhabhJondLRqV8XUXk7OGzMrHvpCKcSOQSRyZtio9KkIOYPT4M12LqDpk1FqaANfnEH8pq3esa
	ytU1dYjF+z0oRpsXQ=
X-Received: by 2002:a05:693c:239d:20b0:387:435c:c223 with SMTP id 5a478bee46e88-38b279592d3mr7205519eec.32.1798100198135;
        Thu, 24 Dec 2026 00:16:38 -0800 (PST)
X-Received: by 2002:a05:693c:239d:20b0:387:435c:c223 with SMTP id 5a478bee46e88-38b279592d3mr7205480eec.32.1798100197460;
        Thu, 24 Dec 2026 00:16:37 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm60862913eec.24.2026.12.24.00.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:16:37 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:16:25 +0800
Subject: [PATCH v3 2/2] Bluetooth: qca: add QCA6595 support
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
Message-Id: <20261224-qca6595-bt-support-v3-2-49834b21deec@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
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
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX6FYDU/ynH8lQ
 Rw9TanWR/hWaMWryY03NxHEShxPwmSypDDHiVv+nvMbP8JpnVbLsHqIsBU5boHLaCfat/jQyHqC
 ATyicR1u31yPSq3+XyF3vVLh3RobLAw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX3/jSY/0z1jLa
 DQLV898Zz8myBk76vA9eMIIpZDIDKWUrPCcboqJsicGm3IgewL0AbOmk/TzhKGoemp7L9XjenqS
 WS8Pi4gYIwnt8ygMOP4TMVVkkz4yD1ISOAMf1P3skYILvjMPNUVmOBo1CAEQA+cfgjdjBta+5ql
 HTDRbMyhKcBCLiUR7NJtfdykhj81jYrZngLeaAYEFI6BTQI+kB2PD1AnX5fc4XySI6PPXOUD0a/
 +ENjUQYQigscdZ0tTEl9zwEQvFmz8WC6vZUiWBKk9lFaQdP/5zofI6vdXOo2A5+vvwB4fyP/ZBd
 OGl8UUMGnXbrRRVjpVDQY6ZpAqyKo6pr4QTAa7a12Qd+L5gwFHgy91WqEQaJgdqGEr1guQ7ojcs
 16FDH2B0z9I3fSFVMpRwAJTD2ZrJ+dCR9ywgf+SLOWL6gH8ydKIfjxPULHWYId+n8KQZo0gLDVm
 rViK3/M0+c82UmTGfMA==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cd4e7 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=hEvFiPB85x_SHy8LEmMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: AeYUGgpGIU11wcHMo3bMxXOVKTNNcdvK
X-Proofpoint-GUID: AeYUGgpGIU11wcHMo3bMxXOVKTNNcdvK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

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
 drivers/bluetooth/hci_qca.c | 23 ++++++++++++++++++++++-
 3 files changed, 36 insertions(+), 2 deletions(-)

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
index 7b4a5ac4f473..e7406ed08bc9 100644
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
@@ -1534,6 +1537,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			reinit_completion(&qca->drop_ev_comp);
@@ -1561,6 +1565,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3998:
 		case QCA_WCN6750:
 		case QCA_QCA2066:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			hci_uart_set_flow_control(hu, false);
@@ -1574,6 +1579,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
+		case QCA_QCA6595:
 		case QCA_WCN6855:
 		case QCA_WCN7850:
 			/* Wait for the controller to send the vendor event
@@ -1910,6 +1916,7 @@ static int qca_power_on(struct hci_dev *hdev)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		ret = qca_regulator_init(hu);
@@ -1991,6 +1998,10 @@ static int qca_setup(struct hci_uart *hu)
 		soc_name = "qca2066";
 		break;
 
+	case QCA_QCA6595:
+		soc_name = "qca6595";
+		break;
+
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2033,6 +2044,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		if (qcadev && qcadev->bdaddr_property_broken)
@@ -2067,6 +2079,7 @@ static int qca_setup(struct hci_uart *hu)
 	case QCA_WCN3998:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		break;
@@ -2166,6 +2179,12 @@ static const struct qca_device_data qca_soc_data_qca6390 __maybe_unused = {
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
@@ -2329,7 +2348,7 @@ static void qca_power_off(struct hci_uart *hu)
 		pwrseq_disable(qcadev->pwrseq);
 		set_bit(QCA_BT_OFF, &qca->flags);
 		return;
-        }
+	}
 
 	switch (soc_type) {
 	case QCA_WCN3988:
@@ -2341,6 +2360,7 @@ static void qca_power_off(struct hci_uart *hu)
 
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCA6595:
 	case QCA_WCN6855:
 		gpiod_set_value_cansleep(qcadev->bt_en, 0);
 		msleep(100);
@@ -2892,6 +2912,7 @@ static const struct of_device_id qca_bluetooth_of_match[] = {
 	{ .compatible = "qcom,qca2066-bt", .data = &qca_soc_data_qca2066},
 	{ .compatible = "qcom,qca6174-bt" },
 	{ .compatible = "qcom,qca6390-bt", .data = &qca_soc_data_qca6390},
+	{ .compatible = "qcom,qca6595-bt", .data = &qca_soc_data_qca6595},
 	{ .compatible = "qcom,qca9377-bt" },
 	{ .compatible = "qcom,wcn3950-bt", .data = &qca_soc_data_wcn3950},
 	{ .compatible = "qcom,wcn3988-bt", .data = &qca_soc_data_wcn3988},

-- 
2.43.0

