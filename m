Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465919;
	b=jKIgq5WZU0VNr+zQXNE3wiGwkOTN/Fbkf/nWCZlEINy/ltFCKp935H2YoPfHqFD1Eq4k
	 vmXpj00jvtLrm1nvNymgGS0e5Xi1SSAjU2YIxgcZ7BxFPdVkqiQlD5JM0oXEPxqZ7KHiC
	 /snxLfCGtk+mMzttYDRTF1K1yNzi1Cblp8cfNMd7Oruar7y9FZyBf+RP6n1fEzTuAmd2U
	 /UKQoV8V0N1Kg0hhh/U2joU6QkBMZfmKNCyCsiZR8gyeRzCC0Gqt3mVwc/mdX6tV9BMPR
	 8GhKMH7GWQGqp8RoS7F6Axe2AcLuVdjXFVPOicdooXBzZHNpGcbjb1oljhwpWopvkGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
	b=X/PUobVvxIOP7JYvKYpiMbpdjhw3InmhIFGgv4tuAhaxDg/SqXWGt9rIkUuUO451O/Ty
	 lmcQvLUP6n9suag2DO77Wlyhf5BPCSSeIAjvmXzFU6DZTiC0oVdiglfxPXL9zcfFe6EBc
	 p3DmUAlMJ2/7RSlRbN22H1iu5Wni1w58urJ+yGfTTr4JoztT1ZizM1D36V4hgLuqJwN0Y
	 cHtvfSLosF+/AYyknmPrG2psxRB0hpRrPKFXOqKzJSVM0D5igptc6/L2TGGR/Fiwbr+Z1
	 8YClM75UPDhmBBz5bVSVE4FPVG8twXF/Q9asrfVd4oRgIenuFnNNN9X7T/QLI7WOq/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5GRrvoM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkyMrO+n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06E9606A68B
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06E9606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5GRrvoM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkyMrO+n
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBqFmq683120
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UlKjGYPi167
	0pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=; b=I5GRrvoMdGV5544OAGR26dAS5H9
	VBSqYqHrdifM6/r2ogYlx9CBbwZ2+ycYpr2XGLDwlCUgUq1QjpltexfSEe4lrW5L
	/BZb3Owt3wQOUHGz7lAnbK5q1UVJRhkn5LhusAeXa8ocA4xKSVaBuiArmC86mQv8
	ws/B54LVYSmipUzhqa/HlRR94GmIEBu0OGj+ufBC+x9IiY/0XB15ypFevKkBIxyi
	gAJRlBoFuWStCga1+d1G3iqhJQtOuYkfaxYDXEWoKQygBNHg89tHwrfqQlrqa4Yx
	0Sx4IY3uxwGmQVDyoXznOwSFHLbMh+Wa22l1c8YlZnimMvQ8SDlgdlr4XyQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rrx6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:57 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so3703512a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465916; x=1799070716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
        b=CkyMrO+nnFrqAaPjn6F9bfFT2haj7oyPIiZ0h3z5YpYe7K5w7U9FuXTNgAdRWPSuQJ
         3GNSy94W2lZEAf5KnNjMAVmUYMsNmIOdfwoDOGq5ksS4OP9am9dtxQZhor57an//3p7z
         sJz0cF8Mg3Dte7QZL2YfrIUuYcIhbNA2tiQNPVcoBmsBNrmWVmLchk9UgBxEOxEvgoop
         KJyhhCLi402eH47zr5Ma+/M79gnkqHtG2Gvb3QT65DzkglqYCZ1UL4Kgr3yNWpAK+zPg
         nnBldY0/kuItniuFrA1FTKZEprptY/UcsLe+iuh7geJCENjRPF+ba+dvNOU5uu/Vlcsg
         sePA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465916; x=1799070716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlKjGYPi1670pQUltdNaXxYIcCCp+HzxerkhOGXf6aM=;
        b=awiVOCX8Z/K9Dtt4Eg8aQYn++re5IEN1YrSkMSWI2eoOaEfMlL6k1h8lhYYINJuyZt
         HqIPqFYLxKaIzmt4Ein11xz0I5vv1Z+AYREK1ejQGIX2ekSjwRRsg4dj74GjsWq2DzB4
         9B9KHVjuMvdr+QsmU6bzHG9UWsDK1X1vnFTUuy+gbgwlyd4tgj4zHqZR/TrL39aTbZEu
         czN3XN+0YBk1xH2vqCC5QBuVMUoyUCqcDtsLCCa1oQj0YQVB5N1kT+0XMqfWAZDl62yN
         9Xxe7Zw0wWJY5Gt5ffFGBzcWUHAZc76PY9QRBuilq+imH0VRSa79M7lPTdACnaL5y9Aw
         G6AA==
X-Forwarded-Encrypted: i=1; AL+hErFf4H77Stoyf9JR3uo+tpdCJ55pN9LT5IzQkfJlqNHGUCeIrrXdVKb5THg8keFfR944S6gbwL78D7gh39t+@vger.kernel.org
X-Gm-Message-State: AB4q+uGKEfAXXMVfW7PBseTnlIFWIypqNi1nXlNvepLvAkzGJXNLE/V1
	4iKTKX5RiUIdf6YeUHiC5kJDsWwNQvgNgfmz5gvATNwu/9E3nAgZliO2aESljlmYZclx2jHtwLr
	KGnBGpE1OgwaShIUGmAv3ML8oj9WXeWzCNIf8USkmiEhn7s4yNN+gHMnrc3qZMAs+ra+/
X-Gm-Gg: AZFdTZccnTYe3sNl4yCAKy+69tq2d+RIu5umxfXlz6mbWJhF7+AkNDePlxf5p9zrtW7
	BCOoC4R2HzAdW5wGh9JbmEEwFl90LHhBWwgTCFk5MMdKNoO+Be4xUk/CzDw5ygcALHZyTczbNnu
	c7msLnxzI53tvSIDvJ1mrkO0BjkomDaXjOW8uwNB/EfGCxOjkmJzEyhsRq8Rc8dPiEf7wXMQ3Re
	ZXCw/d4qBA+GEf7vDfsTaWwnxmw9JnVbOoNXlY+UKY0nvBP02OoVwVBoc0oBZ09nzzZjY71qjDF
	Xqw8s11dGJahPgrlQDb1hUVo/0zxOpX3GXdpEYp6PAmSflBCe1YS7oSk3SBr9OX9BOnHNLQShU+
	Vkc7B4dKwLel0WNUPqdMWvXGKpdVz2xvvdVGbXWQjHpGxrAd36soyVysnIFysgl6WmTCnLoCfJR
	gMkEQWI1O1dxPI4LI=
X-Received: by 2002:a17:90b:5287:b0:3bb:c456:a8c3 with SMTP id 98e67ed59e1d1-3bbc456b1acmr13810848a91.47.1798465916291;
        Mon, 28 Dec 2026 05:51:56 -0800 (PST)
X-Received: by 2002:a17:90b:5287:b0:3bb:c456:a8c3 with SMTP id 98e67ed59e1d1-3bbc456b1acmr13810829a91.47.1798465915784;
        Mon, 28 Dec 2026 05:51:55 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:55 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v7 6/6] usb: dwc3: qcom: Enable VBUS override at probe for default peripheral role
Date: Mon, 28 Dec 2026 19:21:15 +0530
Message-Id: <20261228135115.2721732-7-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX777YAk7lq39Q
 UFEtSqrnywuCZyYtKYf8IOJmfuCqvJDySefOiOQu6G69k2dAl3SY+RsFB8rBsRGN5e1ntS/P6IC
 iYiWMBLgZddq4tnYEtm/oU+sx6PhyuNePVQTJA9p4DEQkQSzQ1vmtsCTWGa/BBT/kG99vseOvGW
 Rt4LYSgKWxPwI2bWHnTLLVQN7jLq/T72mSYVJJXBPj2TcWdjSIPW12ntwKHLBa/VvdXZ1/Fnrl3
 9nlg1En1d4h1sQ32HCVs71UJjjrvb7QxXd1FjBCBab2haXANMPfSBPJfuTVsPBl4R8JeQM4cgPh
 F36S5extfSen/09t3vPuOcB88mjLnydIXyQCqYV20p4+oPe8YC9HB9N2bBK8ld48xW1Czm+z32B
 fGRKPFd1tS0R3l7JWm/8pyK/u4WE8KVK7omimzjkD9FqHRa4ShhG30HW+RVWG4ChwqPPpMKOZdX
 Tnw26yaxlkXmPBLR5lQ==
X-Proofpoint-ORIG-GUID: NvtmvQs0ru8bmKZbvXhN5n12jUIA7XeO
X-Proofpoint-GUID: NvtmvQs0ru8bmKZbvXhN5n12jUIA7XeO
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b32697d cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=IuH4hWJJPPFG7NThT2EA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX6cKYerjnVmOM
 T6UqUKFBc9/E4LkOFamQODi3fJZq4c83bOvBWhgyKAfBV9rOeozpnqLy2jg2hurmcfUZRdd66yo
 Pn4R4dS3Q/6SAO3aNQvWdGGorOrBtzE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280054

When the controller is in OTG mode with usb-role-switch and the initial
role is peripheral (role-switch-default-mode set to peripheral, or not
set), the role notifier never sees a transition at probe, so the
QSCRATCH VBUS override is not programmed until the gadget is started,
and the device gets no session-valid indication before that.

Enable the VBUS override once at probe, after the initial role has been
determined, when that role is USB_ROLE_DEVICE and either dr_mode is
"peripheral" or a usb-role-switch owns the role. This also covers the
dr_mode = "peripheral" case, which previously programmed the override on
its own, and shares the condition with the system resume restore. As
with the restore, it is skipped when the core is built host-only
(CONFIG_USB_DWC3_HOST), even for dr_mode = "peripheral". In OTG
mode without a role switch, for example when the role comes from extcon,
the real initial role is only known to the dwc3 core and this driver is
not notified, so the override is left off at probe as before; it is set
when the gadget starts.

Validated on SA8255P with an HS host attached: 20 unbind/bind and 20
suspend/resume iterations completed with no failures.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 91f4d638b0b0..1dc03be01379 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -1137,7 +1137,6 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 		qcom->current_role = USB_ROLE_HOST;
 	} else if (qcom->mode == USB_DR_MODE_PERIPHERAL) {
 		qcom->current_role = USB_ROLE_DEVICE;
-		dwc3_qcom_vbus_override_enable(qcom, true);
 	} else {
 		if ((device_property_read_bool(dev, "usb-role-switch")) &&
 		    (usb_get_role_switch_default_mode(dev) == USB_DR_MODE_HOST))
@@ -1146,6 +1145,15 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 			qcom->current_role = USB_ROLE_DEVICE;
 	}
 
+	/*
+	 * Force the VBUS valid indication to the PHYs in device mode. With
+	 * extcon, the initial state is applied inside dwc3_core_probe()
+	 * without notifying this driver, so in OTG mode the override is not
+	 * set up here unless a role switch owns the role.
+	 */
+	if (dwc3_qcom_vbus_override_wanted(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
 
 	qcom->dwc.dev = dev;
-- 
2.34.1

