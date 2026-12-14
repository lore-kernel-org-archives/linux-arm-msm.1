Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234636;
	b=wF0eIR8QffEbxm9NoIKxR8B0BjzKS5Qx8mO6kdr4ITVrUynWpH/p9SCDp31Eg+Nit9+N
	 l4+jJEwgfj2FkUhScJbyvbnRTsIDM5qFMeE97A0YPb3Z53NjLMUvo1tr3rfe8dfmNEMtV
	 9iYhSC04DbPF31/hTFVTuOLQbYQtz+3EqraDZOea8qmKHTkn758eoeMD/T8mfFERLKuvc
	 pTK0sRQjjXuuxZ3hK+P5AUlzKlA3Fi31kdMwaAb4HPqbxFEfFbTdksnHkwMI2klZbn5gy
	 ajpyM/NYE5A+VUBwhl+xzibsD3gIC1kT07Qb2ciomXsONwbez9IDzz2eeGRU1UP5xXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CVqCp4Wp05qTMfbNcqN6jJ1343VJMRfT0IqV2nd0iY8=;
	b=MkWwkZclexRr4VhsvrtaB8KDrQrMZl6drYpUmSIkyuvlU3onZnuqQMSCkGXhBsS+DopW
	 DOwZzKoBkV6KMHmVsRzdcB0tljzKOdOe4ZKmaW8LPeWCyBc4c/p+6RKX142aQpC1zMtJI
	 DZDfT2xr4jocZRpeWdc6GwYpYVvYJB+M2BL3QQYg436tuPF1ofILBNe+qaUSKL3QZY+wt
	 ycXbJESU3SK1cs16v7dlCFcb1kzzbE+M5WYUHj3VdXv4QSm1riL7DNYcCXbGTkezpwXnv
	 Yd9D3xqDbv08UHju+EZCAsuKalslkq3YD5V3DlXSb2wI8U1MXqor5G0ngCB67z9dD3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gutmPdZB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXjNcEvE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA08F606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA08F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gutmPdZB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXjNcEvE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V8Pf2832015
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:50:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CVqCp4Wp05qTMfbNcqN6jJ
	1343VJMRfT0IqV2nd0iY8=; b=gutmPdZB+l5eNz0Kkhs294Y/MdwkQczWK7IJqF
	xkW9ktIpi7SYsyXukQ2CamOCP2EoX/nZTOTO5EA+j0qpVwui/A2UoBrDoaXLByVD
	63+eyjQHxTtnpmta2Vmmx4MWt3sKAWekWrd6LVYUCPWFTz01FkXmrd0AxkESGRRI
	/0klOA17IUAApHlegolNjTmz6wgqDFCqW7H8fSb0WOkD2QPHlm7jkndaJa/PFWkS
	a9on8sVunHmfY2P75aH6sFb0J5/+IxllAK7jv3goVjiX1uD37xKp+hZ2RrU4qIGj
	9/6T95UCdgZ2gq0NHOPBNat2TIjMrOwdzQVBXXzeHgKfaDiA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrmy0a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:50:33 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3838b531addso551195eec.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 23:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797234633; x=1797839433; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CVqCp4Wp05qTMfbNcqN6jJ1343VJMRfT0IqV2nd0iY8=;
        b=DXjNcEvE+I9SA3Ie/qyVUF4a5cvLngPuAyNOmP18epVcfqvRjDaQKQs1nfxsfw8Iyy
         SiIMI67pd+4GPDC/2XfzIkQMOIVIiAbsuXKs9O7BUCZgpn2QSgibTqnvu9jeIUGbYWzl
         UYrHLABE1fnnRK2xplMnOO9/jmbh2uBvlA43yHRoLJ4L/zaiqySx1X13npvea/ygeJq5
         RtAJP6yIFc0lrOCseAo3PBstYYDFzsY8dKr7jqppNzZbmJzVwoceI40qXhnOS7Vqcnb3
         ihk2p83Kw07BPwPhN/uf2yBHogczK6U8OSdL+aZx4Tp6qZXlwe0RmJpSUZPGJnFHI4mR
         Uh6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234633; x=1797839433;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CVqCp4Wp05qTMfbNcqN6jJ1343VJMRfT0IqV2nd0iY8=;
        b=LoJDtE1GpvEEtaE0e1eRNgSxxw2yJjoQanXF2qe+CqT5bQu06u/08cMVIs4RcAZy4Y
         QGKKwGw2BmYtkM6SRWYDU8reIRMJ1z/Y5o1lEn+jJ2iqbBGgOvyrQbpNH4R5b8VQML2O
         o5F1QpnXna0G/XAjU/SeEHiD0qJvsDHyNM18/aIb3EBiT+eYoQlDEXiAHWGZCx8z4A3S
         JmSAkoOm8e6dcOD+fEpBC4c/vDfH17XTo4ZFoU6B3TKcsONF+IuuHbil7UrSzeu0YqBb
         SKKdsGUrhZ3ljyDmoQrMvRWOsslbIYN7BeYxxMT2dLNjqm8y2+w1V1cM60aKXKNrt4W6
         WjaQ==
X-Forwarded-Encrypted: i=1; AL+hErG0RUierV7v4uh1VoxTPbJ4NkeuMxs2DG2FYgqJFvXJC05Pq4azwBEWTdJRuYL5rMgY6B4AE6XagP6yO1s5@vger.kernel.org
X-Gm-Message-State: AB4q+uFucTPoEzKVfPSDLcLpVWA3inF6tSBlZhcMvtf5caIjdDCMmUUh
	Bkb479BwxmWIHNyN9zCHJg3k1ncuby0l14cSsvbsl7KBux3p0I4VOPgsRIPoji5I2asE3ggxsVl
	fFXHOw1a+p2DgffHqXbcCna8gS7/jbXFtpYXBmDD5/1CVOVlmiH2a0qaU/UONiVw/noCW
X-Gm-Gg: AZFdTZfSjeBdVueqkI1YkaRytXovkK9BHqZRZQ5SxbLJooF3Gvsw/gg1TJ+cE5I5bOV
	Sl5daPJcYoXbW9H9PKSzFEz2xCj8oyzx1caaasMU33O4DglpM+guCtrC2uLFENXEzH0wE/L4nOb
	zMp10HTsSfqqBd7cRwZi1FPFBFkcrbllMvSciM0VxFtlb3isjsJbprk0gtwUbww5wbLu23dlcuW
	JdFEyEQqLVW41ISNBWU7+Q6sFH4ILG2sAXj2cfmMsbM0s6n2v+aimL1d/6Y0SbGklcunF3CzKEO
	SllgtMG0G7A5/nlKQaCFNQtn61zPOUxQo11UMHY7dcNmdfkTT0nv+zttjL3kYpQEuY+/WuX5NVr
	XX7Y7NMBAJYhTF0JhJjuJZg7Y94E/pz1OgKqgVvqnYlCn3YAQklQPaSBgPQgZHcri3MQrlHdfd6
	321jP2tVizUqcbicBzaFBY
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr12344222eec.0.1797234632600;
        Sun, 13 Dec 2026 23:50:32 -0800 (PST)
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr12344190eec.0.1797234631967;
        Sun, 13 Dec 2026 23:50:31 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm24757663eec.2.2026.12.13.23.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:31 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:50:29 -0800
Subject: [PATCH] Bluetooth: hci_qca: Break endless crash and recovery loop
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
Message-Id: <20261213-fix_qca-v1-1-d19d2caf9d39@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMSfH2sC/yXM3QpAMBgG4FvRd2xlU8KtSNrmxefAz4aU3Lvh8
 On9ucjDMTyV0UUOB3uepwAZR2QHPfUQ3AaTSlQmlUxFx2ezWi0KtKbIU+QGkkJ7cQjR91TVv/1
 uRtjtndN9P9xOH+hrAAAA
X-Change-ID: 20261213-fix_qca-9edb983e8be1
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Matthias Kaehlcke <mka@chromium.org>
Cc: Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMCBTYWx0ZWRfXzBG+Qsndll8w
 cdJNuZLrodPZ0EsTXbBsinwqYiXLskeTtps9uuYUYhDWOx+cr1vd0jQdTlbTi+VBtKOu+PHrQts
 fLM7179nXJslpW703JG35CFG5ixv1V4kOt7S79/NEsCG0t5t69bixgvHzcZXbYLDkJ/zQ4Ti2cJ
 pxo/CA2MvwjlQ+/VSiXvWcbi2KWuzFiEnBmQeHvmad5sOGFp8GGSc31vxgEo9InGxpld7WW01Ca
 KiqekOtkdezPc2IKLSO0MLuBSip7xs8vHFFeZ+VNYoSWi2MCBI+Hp+yhGfub/MI41niNV6m1t/z
 UrnrY4qL08k3m+WAOdyjSKTOpiLWx6FrrP81Bqv8EmOsCd9YqzHhnL+Q6ZOoycN0kKFGM0xOL9l
 j1Dlodpz9sz4rJ/7o3R96qTS5xS4mu6YY7j3DNsjLsbZkuQscnKPV4kFWRyKiRmyga6XBfg8DIB
 cqx/y/vOJWMu5mRXCSw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1f9fc9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=k8HdRYD2M1i7CFLMLtoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: K8rbCE0l4wWmq4dTSLq9ruFDfKrkREzx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMCBTYWx0ZWRfX09mdPD+T6Ueo
 rCodqIywVTCUD/NZYiYVvNi/dTmGHF7s1K5RKvlBuXIIYj55jjE4Zj0AjEa79zeqqGdgnczFuSx
 it4LVdL/HbFVTS+Jl60s4CySWEmbc+Q=
X-Proofpoint-ORIG-GUID: K8rbCE0l4wWmq4dTSLq9ruFDfKrkREzx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140030

A critical issue is easy to hit on the Glymur CRD with WCN7850:

// First download rampatch failure and retry.

  8.900156: hci0: QCA Downloading qca/hmtbtfw20.tlv
 10.911913: hci0: command 0xfc00 tx timeout
 10.912045: hci0: QCA Failed to send TLV segment (-110)
 10.912058: hci0: QCA Failed to request file: qca/hmtbtfw20.tlv (-110)
 10.912178: hci0: Retry BT power ON:0

// After a stall of over 90s, the version read fails and setup retries.

104.030471: hci0: command 0xfc00 tx timeout
104.030639: hci0: Reading QCA version information failed (-110)
104.030674: hci0: Retry BT power ON:1

// Setup succeeds, then the host crashes and sets up the controller again.

105.651125: hci0: QCA setup on UART is completed
105.677538: hci0: mem_dump_status: 0
105.677545: hci0: crash the soc to collect controller dump
106.148809: hci0: QCA collecting dump of size:589824
108.125891: hci0: QCA memdump Done, received 589824, total 589824
108.130858: hci0: setting up wcn7850

// Setup succeeds again, then the host repeatedly crashes and sets it up.

109.660188: hci0: QCA setup on UART is completed
109.687902: hci0: mem_dump_status: 0
109.687911: hci0: crash the soc to collect controller dump
110.160784: hci0: QCA collecting dump of size:589824
112.140129: hci0: QCA memdump Done, received 589824, total 589824
112.147450: hci0: setting up wcn7850
...

Fix the version read failure and the endless crash and setup loop by:

- Flushing pending TX data with hdev->flush() before closing the serdev
  port. Otherwise, the stale data would make the version read fail on
  the next attempt and cause a standalone hardware error event.

- Cancelling the pending error_reset work, which would otherwise crash
  the controller after setup completes. The hardware error event that
  follows the memory dump would queue error_reset again, and the cycle
  would repeat.

Fixes: bb2500ab0270 ("Bluetooth: hci_qca: Retry btsoc initialize when it fails")
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
The initial rampatch download failure and the >90s stall will
be fixed on the UART driver side.
---
 drivers/bluetooth/hci_qca.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index f695fe3c70e7..d9ce066e5b07 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2103,22 +2103,28 @@ static int qca_setup(struct hci_uart *hu)
 
 out:
 	if (ret) {
 		qca_power_off(hu);
 
 		if (retries < MAX_INIT_RETRIES) {
 			bt_dev_warn(hdev, "Retry BT power ON:%d", retries);
 			if (hu->serdev) {
+				if (hdev->flush)
+					hdev->flush(hdev);
 				qca_port_close(hu);
 				ret = qca_port_open(hu);
 				if (ret) {
 					bt_dev_err(hdev, "failed to open port");
 					return ret;
 				}
+				flush_work(&hdev->rx_work);
+				if (cancel_work(&hdev->error_reset))
+					bt_dev_warn(hdev, "Cancel hardware error 0x%2.2x recovery on retry",
+						    hdev->hw_error_code);
 			}
 			retries++;
 			goto retry;
 		}
 		return ret;
 	}
 
 	/* Setup bdaddr */

---
base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
change-id: 20261213-fix_qca-9edb983e8be1

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

