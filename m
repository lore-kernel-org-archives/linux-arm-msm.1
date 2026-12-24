Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104490;
	b=4L3NfowcnWAfoWWUlRNnwCVkXmpNScgGeI7y0IAN21ZhQ+OzHI0AYhDROiyds2CzRbj1
	 tWi2P/JFsYcDnyqyFvaAlFPIB3U0VowlISW9bfSGBPIIFB/B61ZNMxptJJQ7hugZ2XLqp
	 oPqxlB+fNxXDUj3Ebz/p2qWlETP/1sPftf2s789fW9S4glIHnc6KeHst0yvC/TSLl4iRe
	 TeCEUvRcGAeCKc0XfbfzerecUdhcuwijRETOu7LbGYyubmh/XHiZLzYn8c9Absf2ai2LT
	 GHFhc8o7BwTaIXSSPXrrJqupSdzlJwsToPlNwu0MkaMR62LGUCV/GJZIbZYcwRF18vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d/RupxPbb/S3TV21qwF0sbL3T61Pnpy+uhtmIJI8Q0w=;
	b=sePSh/0f/pGObQqatlLvDWUEqX+OAnljxENmNsjPA3q3SgcBqRf3x5c2xGRjAbyS2/yU
	 1RlhajF6LkOZ11ObPxDn/YqGkxS37MIDQsiCJ2zq9jEsCdgikAOWyIIdMuoNLGtGtfVk9
	 sqz7nMo97dmejqv+wWgbWi8yUhoWlC+CJHFDgQOmaWxL0LDtqrpd4H0AXirKASb/mPtf9
	 bb60A/n+eDev3uikJ08lD+6yjBT1wO5tIcK4vJil4nkcNo70HDHYrJIITESB7cohHvqKb
	 zyv4JCmjFHNI4PqBT2pKMW0pBGnuuDfGr5BRv9pWVeamP2u/+IJLzzQxk0xgzNJT6Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jQO3xDAh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CcMzRRDQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81FD606A324
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81FD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jQO3xDAh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CcMzRRDQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93UAB1950917
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:28:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d/RupxPbb/S3TV21qwF0sbL3T61Pnpy+uhtmIJI8Q0w=; b=jQO3xDAhNkeJfaJY
	UcUumIfXWYjcblaTw08ieu870QyTPVgnA2OAt3YdZR8ghJGKdTZ1GNm0l0xAb6qO
	S6lNP8bwvpgFJbZOJLNYKfm4jUvyrHucBpuHAceU9PH82Vxfbimo68/iKI6gMCql
	hILaaRO6Zohp6BFyPz2lVVAOH7nd6dS+1NtzG5y9rjXkjSNmCfoT1bSMIMP1BDlY
	uv8DyaeclF2c5wBLqSl5Se05UQ3usvYy5xDMtckY1g4iM3hTrwqxFaId7o8q7Zqr
	dtmUBNj7oHdC979+/SaJTDJ9DTc7rbdCec4ITv4kU4xWBBk21SnvspL1GTBQxKW/
	1sMpLw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd9hkr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:28:09 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa8523538so2880160eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798104488; x=1798709288; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/RupxPbb/S3TV21qwF0sbL3T61Pnpy+uhtmIJI8Q0w=;
        b=CcMzRRDQbIad8wD3c/Dlivr2HWSd+P3rf9F/JeK3F8AwTo8B2fyhADIySKmHHhcrBj
         sgGEcFr5h4GqnTnvcmZ4aHDA2c/xgekmiS/IljcwtMJj75RZXglWVskaWYarDbyyowTb
         Jo6B74nuN4PsxuO6FMI12nHCYztLuyKJuOeLzg9MX9R//fyJADji3nnS4Qt/DU4ZUVDi
         BBPCybZ5n9aqyeZkWbw3FCqXJa3ts6zheNx/mpVb5dCv1A1xlNNUbCNqzSqytQWUXSXo
         A4VTf8TJ4DgJyS0DIltpPM/3r7wE0gDBmoLjppobhRea50/TqRDfZw8rOcSl/USDvv9v
         CUUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104488; x=1798709288;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/RupxPbb/S3TV21qwF0sbL3T61Pnpy+uhtmIJI8Q0w=;
        b=vDExmOmyPWFqbAzZdPnj/yN8Htwd2h1japrCegVcimWCX+XlOT8mCPLRyqm6ir9Vq5
         u1IfhtFaJu/gVj4f57w/950+QR5rXEIcly5jdmMf3otY9UmdzlJvqRTD5gwAhPD25H/n
         osYSUWNj0NDh//NoRpj1CusSHT5D8ke7VoSp77Tzmjj3RmfZ3mWy9ZadGSQEjwrA/E3v
         aubY05/dSRm1O1qkjV+9O0CtcmyCE6jwPKWTS3cEgAGnEQzzqVpI29Ddd/JOiI2GmY8B
         bPHuUDVcsB7bTkxZg6iyow0q6Wuph07DPJvnDiHZ5L1SLt94oD+uQCEM4IETEpsci7aV
         vYDg==
X-Gm-Message-State: AB4q+uE4OlM5JKeRtmtPLgUwmsSqbtiYuXH5fU4E+AxLn+SmlT9ZRFuo
	qTrHu2YlHRu/sU1WMuzGR9CMIdqPkdRFLJCNTPjx8fwa2Q6Y/0F4oyf7EKHdJtmckpUhoV296tm
	Ite2OlXTfbky+ocXam80NRdG/uuR8s865bmHbgHkTlfc9A17UoJ6NAsuPJCrF+d7peIZh
X-Gm-Gg: AZFdTZdFLyftPwM8rVGhH0xfFSZJqnmBrZAVwEWjLQ/wtSuWqUZhY81CH0sCWM2yb67
	MnnCFQnqJwqoggKq6wYcyVgTtWygYBGa06sppM3fHGxp8X1OfMWimJZuvSj2e+lVF7rsMmCzN5L
	Od+AJof6IXOWaLdamFvAPO3Xd+CrVRTbmUMLJdBq/sip7ILAlJjBzHWNGjAO0zrvwAu+aiVqzN+
	VJVk9yi5khXSrWpHkkRIf8z23CAZT5AEGQQ67L/0n2ER88G+2RSbA7u9BE0ShnCx6Vl5F7UJZ+V
	3Jyt11Tx+0yJTgcqtTFEQ6MMsea00OIkBS2X18FthkjEHVXLSFeX0vb4XAnhWbKLe2EEiNRPjRE
	2QQvP5fUCE6arXrqlD26rjPvAZ5z69drXWUDPAtPaBXQf0qAS6mHeCdRPIl2Mprnj0lnkK6rokw
	CUEiN2FToVJFPZuQ8=
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38b278826acmr11593592eec.13.1798104488382;
        Thu, 24 Dec 2026 01:28:08 -0800 (PST)
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38b278826acmr11593561eec.13.1798104487863;
        Thu, 24 Dec 2026 01:28:07 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm48560109eec.21.2026.12.24.01.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:28:07 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:27:55 +0800
Subject: [PATCH v4 2/2] Bluetooth: qca: add QCA6595 support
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
Message-Id: <20261224-qca6595-bt-support-v4-2-a83e8662037d@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104476; l=6489;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=qgInIFB5yY5OGHd9ETI9qerUW0FTsGmEMb6WFefH8CY=;
 b=QHrP8IfafCTopRWqckZHwqq14MGjcvnE/hLK7RT45BkQmJsD/ps5yuOnwRKzVirqe/Pc0r4e6
 Gqpj7rPQRD4CxuhgZBOJ+SwsDwXRkTCB4s8u7EYSFC8DBvko7nthQ6M
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-ORIG-GUID: vxzRe4_Plwd4Imnj4UgUd3zMXmA3wL51
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfX/ncwrY8QfXNi
 sfv1bv2y2GsMsehgKvWF34oJcyCcJI0bfSGsq3ybT9S1QWz9jdlRFInPJFW/0zO4Vga/RYQJcmd
 HeSG1LB2/N/DgEfA4eGhJQIncMDtHnuo4/XJ2JS4Lm6t6QrYYzcvg7OtpOnodOXDPYFP6fEBqat
 mHNYbY2EP60xxjQqNsSDnfmkKRq7OwKBiOOI1K2pfjyVbJ0p0Tva34YeBwVtyLY6a8hM2gOrieo
 qqf+4m5UI2J3GmoPSyuEiSHWaOxebsmiF1B4hCMtGUKg05PeoAii+F4gqR8HJFIsD3x01nE9WXr
 UpyqD4xjWIDdBUAUPTSrTrKo/gPmztzG1CdN5A1o0H5JVRGtwmQa0FbFOIuJU2MXf7QDUf5XV+g
 1yCqeWaHUyn8gVFbWpWA2kr8LsnJ6bGvkJ2SSKV0urDoNAETOqCRzB7MZxEY97RtyE8JGCtxgsj
 Umlb42bt0RV8lCREaeA==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2ce5a9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=hEvFiPB85x_SHy8LEmMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfXw2WsfKvuE6+0
 X3JawUpSOa7nS7hUGU8ezlNdytHUruXm5fL2WnR5HkLWa+cMAU2H7iuJnLV+E3Zy6G8sG2k1KKo
 gvKJ12AFW8gSdTY/fvnCtjOW3lo/+xM=
X-Proofpoint-GUID: vxzRe4_Plwd4Imnj4UgUd3zMXmA3wL51
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240037

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.

The firmware uses the "gn" prefix: gnbtfw for the patch binary and
gnnv for the NVM configuration. The chip advertises wideband speech
and valid LE states capabilities.

Also fix a whitespace error in qca_power_off().

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 drivers/bluetooth/btqca.c   | 12 ++++++++++++
 drivers/bluetooth/btqca.h   |  1 +
 drivers/bluetooth/hci_qca.c | 23 ++++++++++++++++++++++-
 3 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
index 2b186de8f64d..7cc55852002a 100644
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
@@ -886,6 +890,13 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htnv%02x.bin", rom_ver);
 			break;
+		case QCA_QCA6595:
+			qca_read_fw_board_id(hdev, &boardid);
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

