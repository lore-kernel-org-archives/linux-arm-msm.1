Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164596;
	b=B+WQPGKIZ4z0ChO8zX4jS/BF27h0vlUqWf72hg13JHNffjLpKRj4OPNV/6553mXtAJre
	 mGyNf6ihuZugMb6R813V4LTA3qQeGhM6e3JGwhHJZTT6ANZ0CBJ1mz8TqA5IVQQW7fE1V
	 NQbA3GA3/t4pUkr/7O5+aMFRWNtYRtGhyvkXIiYAzV5rPeT85EuWKTb2XH0j1/2U0joPP
	 TJPz8m62024iUg+keb54uKipxYzAaCh0xgDGxjx2NNKsVL8J90yhtMtjZ1ze4EVQHdutM
	 KbAcdCL6IBSpsJ6UWA2lLQNFpmA/1jZgVRlt8lSHam+bmGrQnxFLXVp0HdE8s2Vl0pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d/RupxPbb/S3TV21qwF0sbL3T61Pnpy+uhtmIJI8Q0w=;
	b=M5odzf/PVBWbbf+1MHLeiwWbikxz3bTEHTpmNy++brCQQPqB/httbDPNdbCoJFAuJWWz
	 MX/WBv37fbqYk9ptfkyuDlrFazm+mgRGhwrAqff2n4YrBeoAv1c4W5k1pqlTmnf0A0Ypi
	 wMR+xHbdoC/xm2krSeKl4LnYktYfr9O9OfPAcDrzLyT1BuNEJx2IOlnuAVFzFsZUK05wx
	 KMtY/jDIpMZezcI1sFMnaCYFJtLrTe0+WRXEefUDxBQpwsn8htBGv94UguHBWYc8VEZsp
	 balbZa6Pb9/OvPbAF89MbgtKZTgZ3e3y7OE/wkC96gZmDifZBaoOeIcXZzPg24Bs89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WSjz0yVe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PjmRxWKH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC3E606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC3E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WSjz0yVe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PjmRxWKH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0RbSN3944166
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:09:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d/RupxPbb/S3TV21qwF0sbL3T61Pnpy+uhtmIJI8Q0w=; b=WSjz0yVekIJYbGYC
	F8964CRjasnmLYu5RXW1BDurOjn80bn1Vf2X2URHDDGVtsU789vb3KA6PXGoHXJc
	xuhgEhPuIEQeXgmtZDIcNRPhfj3cvnvPzqK60S/bHkSJZjTi5i9rSG684R+UsAOE
	mtBkHgcSuJiwIve5J/a8Sr1fA3DIuUAo0236f8j6aTX/ysZY1zutHLl3Sq2u63Bi
	KVR/AMyn+MW3fomGsKTAo2FiGM5aeSgoAv/mh1Xi0h2kRPMgLzWqmmJyaceKeRWF
	XAeTynPcTfJ+QfNQh01LBZ57tryOhM5SPA6UkJGvJeSIbdh8CGfdLIaJ9RORs00X
	iDPzPg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpdbw5w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 02:09:54 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so4517614eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 18:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798164594; x=1798769394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/RupxPbb/S3TV21qwF0sbL3T61Pnpy+uhtmIJI8Q0w=;
        b=PjmRxWKH8LfOM6iIufG5gnkhjHRtcc4JUZumya21ZmXc2ujTO9B6gxsOBG1pemgu3r
         cIT2BycBWhK3VExIiKhiYwx3qJHOc6h0s8ZE7W+bYWK2qt5Z2U7IzIBbqn5H/2yTxlDc
         VpwC0prPnXU6w0EfWsffI68TWulTccfpw2kr3RNiNd/+IAddZYariv274EyeE5Ru8oSh
         Piha/qGVz1NmlK5lQmWOYFlEiDUeaSEAkJSosRPtQpoDs6Y9FOyLBdlejccr8+gwT4Qh
         8+XKF5MXmvPlgMK8vR0QWllyBnBQKZ1yo0ANjXLBhUaXzAldQ1J3sLoaGZ97FBOXOwBc
         wRFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798164594; x=1798769394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/RupxPbb/S3TV21qwF0sbL3T61Pnpy+uhtmIJI8Q0w=;
        b=qqoJRsat/fQAVaC8CUlC9ig8CvrlfnMkcg0KgYnnaEBmx7tm6fUkYg3B+TRnC2O7Eo
         5BpyVTxyGOTNunaJwuqelFvQc2fXR0w/uODMc9yMFPFsDOj1WPitPEz0HkW6yWmtnef5
         97VCXAm06s2Rd07snuwQwOrbcipuWZ/ikqzGieGovV+pD/E19VRVwqsf43/hb+9MBS7i
         po52uPsKOK8TSl9jRlFiWilQD5KlMLLisHTGWKmjhmRJCst0WCa+Buq62pQP0dXjSo6+
         /GTLj8ck0TEvf832acTV3HoxtV3862dx6EahF1x0zY+0k6itsK8U30Dr1GqXsdu0qbJ/
         wPaw==
X-Gm-Message-State: AB4q+uH1pho89CXUlx9qbGUpn/84aPYIDpGrcGEaZMbaglBcCezGbrbS
	/TrQddsWC1aBOKktKSWvrcUoc3lrhFSeMb56cKIQxfrWfmXO9kKZJkJubZHPbBfj7/g+bWkLWah
	QDtkn0+PS9nh5N+c+4UblH1N8rtXwFCJSOu+3SzLzgMFSBR6OT52xj4kUB8Q3hrH4nCLY
X-Gm-Gg: AZFdTZecemWaV54uuXuR9MuGe0GgFKNhFGxXtA84MkWln+Xda1gVaPFou4B59d34dnN
	olN04dLGlZvEQrtllQ24RIn3mh8YhNMD5ijrxhWTPbNskY01ecDdCT1yK3KEOhoWLL43u5/x9oC
	8bwPfqlddyGCIU+YJQJNkcxXqarrdGFmPZPFz0yfuIHdgpD5J8fL9ktcgJdvRjzNqnrKmi7aUyh
	16HPb1FCXRFhScwbaFrqw/nLL5gNrtcRo7V9jAUPwQMqS0+toXki+j2WS9qNXnnVQlRu3TfKTpI
	LmHXLjZJJIVAtK5YBnyYOnf64k6wCBGppGkoMInBIGZG7g/35DPNanJKEdRmg4rg5GkrrJFG9ky
	D8FIbcKUHaYKy8VXlFfKeumtmh9tne5074Kpp2N8r2Omb2TI6gLOwoOEbpKCnu0b5mH/zXE4qVI
	bens5Y9h48RUgAQI0=
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr14641625eec.30.1798164594227;
        Thu, 24 Dec 2026 18:09:54 -0800 (PST)
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr14641585eec.30.1798164593718;
        Thu, 24 Dec 2026 18:09:53 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32218520eec.15.2026.12.24.18.09.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:09:53 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 10:09:40 +0800
Subject: [PATCH v5 2/2] Bluetooth: qca: add QCA6595 support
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
Message-Id: <20261225-qca6595-bt-support-v5-2-e46f548b0d61@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798164582; l=6489;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=qgInIFB5yY5OGHd9ETI9qerUW0FTsGmEMb6WFefH8CY=;
 b=sbdi3bs6VBcLOhQmauKsyj46dPYzPQC92E0MWDv01do1Z+Q2PIQiGz4/sgGvZHvp36vxyc78n
 4jARIlhRXSFAVg7zzZ2hQH69h32AbhLIL0SCqr7xb206bY603Lud7DV
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-ORIG-GUID: zHkZ-o9xrj1JLbN8oLPT3yTtOxGKm0_G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfXyp+6pOhOllwU
 VeJKh5jb6ENc+v0HH9cQFfrAjCxQijH2QjRx9UisurpV1Phc3KwYg01qvFvF66XmIJGnckZUohS
 NlqU/JtmEL/4lSxNH1Q377GL2F9Vuu9HK3hPTPdRnGsBffGM6si+HbTPLQXS7g8Zr1VCdRtlOEF
 v+ViTTJuxPaJ37z8mxwDljSkdqiTgn9ljDtcYj+ohXGD6lEUT94v6RlnXZ7TWwoRmcG/8trkF9/
 OiTlg9AXWyutWNm24GCsZ8jcx6NVBj2aXs4hqzRWbH9XlFMhOiLRNMQGRgGla/YBwgSWgvlk82q
 sgMyCLt+DzjWoYpDo9K1Vkua8ti/BFhFqYMEn2vLeVu1E6Zgx8aO/PESR/D4mxXUQEWsiODIROZ
 3dNUpTYd27ZFFPr0R6fLeJ3+F0wOiI8I62f6B3R0iJlTfMK1jnVyyqSsNX6huKuWRiT71+AJrxW
 +A00YFULBjvLEFFS/AQ==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2dd072 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=hEvFiPB85x_SHy8LEmMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX+9IFrUKepjeF
 zjZMfVjQ4kR7StQxGtiUQ9hIOb9kI2vcpkUuWQNxSJNI41yyV3S8Kb9mcDhi6KeRoNnBRdKXBjZ
 g0RT3FRKb97YyDH6CjSpYd0MB1iTwHY=
X-Proofpoint-GUID: zHkZ-o9xrj1JLbN8oLPT3yTtOxGKm0_G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250008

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

