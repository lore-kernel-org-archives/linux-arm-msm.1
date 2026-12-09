Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826155;
	b=nwd+s7DA6l0noauI7VpQneFDK66QIQ9kTDFLNyFSF/ff+gCbKGDq5U96aYueKnCXVziJ
	 mqdh16Em77APmWV/HSsiQwYxtCViTaPmI1y5Nm7eTCOjIjreKrB8Dlty1aBs8MKWYVH+J
	 wy8VOU5GNXKBXl1irVKkuCYKaSP8bj248AyxcQEFPP0OV29WliZncTjT0hTkFtFFH2bPF
	 RxjQds7f/GX46Pv+7NfI994LVWFERjt5RqgleNNUjv49l/NuEfXARD7dUbzdenoY0xkg4
	 iJCNYXuPKUst5RRfY8ekqBVPZ8r3gHgDl+DfWFwysz5azsrCnJEkIlHDUJpj9dEHsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
	b=e1ea7LZcbvqT2qCmlm/3iUd4Dom0009BsdwcsKKY/TbB6SvgR8RB/yf07SPW0l2+M/4S
	 6yyqSQj/KExdrqVE6bpb0z+KEHDyopEYOjwkvN73RmG6dm8wM0l/6UK92Rczy6FdIwmA9
	 Y0HRyxXkA1LzLXKp8lqGvODAXxPD9lwOT4Nqvm4LfOt5l3m+z1e1KoIqfczo65FwfNxV+
	 putZG5QN6xyBJnGo49BhJcjWICKR7dsbD1mRhUViC0m8GfuitQkvntqLd+K3LDRSjdCji
	 yutB2Ec1FQ6iCT0iWQ19tn5y3+9rGLJMmT+4JMfNGYpjoxOLf5DD2uSah8WqT7Lhupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpdvXvow;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDo14HOq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62F7606A695
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62F7606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZpdvXvow;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDo14HOq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkoT2234394
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:22:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=oqk+FHjJ3L1
	dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=; b=ZpdvXvowDFIQ7HkjF8lO7iayqUB
	ePf2xbqryAqtTIQY1Kybkx8QrV0aGkN/n0fKW1tCCrf0LeXGgLSGoGYXCh5ITlS/
	re9CTtlkSVQuSEeMxCGxx9yCk2byl5CgS5Fd3T+PU1+SK0q30BPgVqNaU1dIKeFA
	6Y5MPnOc49g/4gtIEzlxB9wRlLG1nKrMZ7aoEC3KYgzZZTlwp0K8agRDgRRCwMeM
	fmYX5+/uos/Ilcw9+klRK0NuSj+M5Mxrhg4Q5GsU+BAMObjF6b/FHFsznJedLigv
	ObhziTEAnj57zlbL/TDtkWOg8lE5spHhGrFp5ynksBL0NhqPY4aGKZF8PUA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjqrm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:22:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05c68629cso7831515ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826153; x=1797430953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
        b=YDo14HOqOq3msmm7Ryk71VTWkeuFENmmwwDSZwvxuuksVmbhPQILlFgj3XbWtipkN6
         TXqmnrnz5qaLZTYPVQrDIh2hTeq/FVCvpA6iRrzvt5h9kgkcxWPp1A8wjOFrHIeDf3oc
         RhyHMlij5im0HKUYrXV4XMI0QyzrLCxtRbpeWTJ7k4U/qQiUE37i0xnLV/IoKPzHgME1
         QkQH4yMNxGIYl4/dYI/25ch6Z/L+lsPTNxDvs8UYJZq1cd4DDTQIu9ZBtXRlaquBk1Ur
         WM8F+8qgnr/Lqf0fUGsmlxkvkNPsYYLc1I4Kay3pIVF2IrBI11Yu7dvhvlNmGmLa99mw
         NwwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826153; x=1797430953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oqk+FHjJ3L1dP5IAwx32pHCFilGDsrvaJXx5C1ADUko=;
        b=xHG2qc59M6rf7x7j66em9SE+4nE4B/nHRQHh05bIj5T0n9P1FrtQFRBM9riSd2oOgw
         nwvRpaSeFvxmwv4xkSGv9Sl6KIMQEuR8BwDwrPNlJ748WtEYj2/O0uq4aW1qoAfR3HJt
         cZrS/8aQBTvdBOcqV0V8Qu2iRpnekU276891PpkvX5VtjyQRVVjsoD66FMi/WNyOEPjW
         EoB+jwExCseylJlf62s8zfiXsrj+TVrnKlJlVC6QGWPOrM03POcb8rk2nDI0ve0vqFlq
         z8+/cdp+141FlHLdyxFrcJWTAbpm9pPrHv2SRM5Fvr96eQZqHXtWxkD4jRzyQ6MiVYaj
         JTlg==
X-Forwarded-Encrypted: i=1; AL+hErFKHxSJytDtnDPk1JKGmcc3viMpqdk5Ei03BVVSXMeydWIt0F0mGNFzmvx3ooHTbkTVz8lcfAw1scaYJ34X@vger.kernel.org
X-Gm-Message-State: AB4q+uHXoabH6RtIDowuqfWn+defGGfwLszxpTmMELN7eOArILoMAQLg
	YJa1juxY4nPZ6xduwmsACbRV9RlHsU+48C0j07kXGytvzQcgicVVTfQg95gTQM34zqtjFrt3mIy
	b0TxoLEwd+/x4DwM10tsQb9/mxBE2tHZ9UTk5ZuaFp8HIJ5qJUZhjmWlx+d+5bxy+jBvq
X-Gm-Gg: AZFdTZfblgy2wmXsAn8CygMlqy9nPgNOzSL8Px8xkRxg43Gv9URBCR2DdWhNs6Pb/fU
	y+1UlFohF8GoPQmngn/w2bfwOSImntDEp+hC05mCk2ohA8RJYOJ2Alk6T540OVchQySStXWghMN
	N83UmXM73KUGmJ095Mde8rQCdH0fT4D+hdQW8fGvHqyPT1w/s/8aKzy8vHoVtnyQxSfSG3OJl1e
	lFtVORV4UCNcwG7CNEmIfh94XBh9Ijn4vM2SEEvcyPnuy49HzoRO3xvXRQbzUotGnFEUWWnXAOj
	FnpLbCVUnN3w6BYwrRrEHHfCbAsoEY+OX4YQ0XkPS24OyTVxs3UnS5ijIl2EcJq9bdZryIrGCCj
	xQjvOcVEyQ1dQdtYIbuAyGSu+3kzJ5W9OktlbK0qI3R/dZ44dNQvPuxL8FYPQJFOP1MqUNSQqxz
	I1WIO4nQ==
X-Received: by 2002:a17:902:ebcd:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f42c33e61dmr30489845ad.8.1796826152665;
        Wed, 09 Dec 2026 06:22:32 -0800 (PST)
X-Received: by 2002:a17:902:ebcd:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f42c33e61dmr30489405ad.8.1796826152212;
        Wed, 09 Dec 2026 06:22:32 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:31 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 7/7] usb: dwc3: qcom: Enable VBUS override at probe for default peripheral role
Date: Wed,  9 Dec 2026 19:51:52 +0530
Message-Id: <20261209142152.3389756-8-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 4_VATfX0zgMlf_abn-i1BLa9djGwuay_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX2wxLsAwx7Z7S
 YjtaxAK5eprfkx62lmKb8U9/mk5UbyQCStIE/EPnhH2NuGrBvrpV6/1wKZYhceS81UlmrU2sG9L
 k35H4M1katK+zVCIfwOnLVwMPZt92Hc=
X-Proofpoint-GUID: 4_VATfX0zgMlf_abn-i1BLa9djGwuay_
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196429 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=6vjEpHyq_EskaYpSVAcA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX7MoH4CTnd3ML
 z5Q6bo8LQivwvl/KqsmRcd8knLO6rhln3vuRiB6rO9KDITgZuSDHaoJ91n1weX2wpMag4DeexhO
 9+9c/3+XHhFedh8Uj5xAY0u3qxrR8vdYldQ9vmFMI4AWpSe/LfM7dCApvpN6Hp/pkNLTjt3Canz
 nwfWMyaENV2+s/H1rZ/Pqan/Im4W1KutV1Ezg9pitBVW9N8yo+l74Xx/DbwiLx+ztNrMlKUuh5f
 WGGYi0VheCrlPK+MY98494U53xz5Z0h4Yz62mJrIQ8Ex/87fuNMiW/ED6QCCUsxZV14uTC7iDld
 tWojFdZGN6oFrhSGKJ3OFfpGBElaPZ6wiRKCulI/3zIooc+xAYVk2jcTl8joqD0qPg0nZXrawAJ
 yqIqpe9vrwujRkANfO4lqWOrlu6NH+WShaDMQamFZ9dE9YmBq8d747y7bVLlVIvuZRfRnZ8OxLR
 3zvh1tJfePPJSMJVCfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

When the controller is in OTG mode with usb-role-switch and
role-switch-default-mode set to peripheral, the role notifier never sees
a transition at probe, so the QSCRATCH VBUS override is not programmed
and the device never gets a session-valid indication.

Enable the VBUS override once at probe, after the initial role has been
determined, whenever that role is USB_ROLE_DEVICE. This also covers the
dr_mode = "peripheral" case, which previously programmed the override on
its own.

Validated on SA8255P with an HS host attached: 20 unbind/bind and 20
suspend/resume iterations completed with no failures.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index fa4a410ab7e7..61fd2eaaceef 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -1037,7 +1037,6 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 		qcom->current_role = USB_ROLE_HOST;
 	} else if (qcom->mode == USB_DR_MODE_PERIPHERAL) {
 		qcom->current_role = USB_ROLE_DEVICE;
-		dwc3_qcom_vbus_override_enable(qcom, true);
 	} else {
 		if ((device_property_read_bool(dev, "usb-role-switch")) &&
 		    (usb_get_role_switch_default_mode(dev) == USB_DR_MODE_HOST))
@@ -1046,6 +1045,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 			qcom->current_role = USB_ROLE_DEVICE;
 	}
 
+	/* Force the VBUS valid indication to the PHYs in device mode */
+	if (qcom->current_role == USB_ROLE_DEVICE)
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
 
 	qcom->dwc.dev = dev;
-- 
2.34.1

