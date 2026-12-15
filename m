Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340676;
	b=sXHV08aBE8CuMW7TAX/+iQYJcXQ9/iwDpLjbJsB36HN5cDaYAb0FdWRJ+UcHF/j52APp
	 WxMsPhXjl50H7raWdDbXZAHLyD+z9V4DExuh2at/90dAudM45VfBLAD4awd+/BLjqmade
	 asFs9mzAxo1E33h5IJWjxQnsDBpz7dP1dM1VaYe6PUN/L6UxyD5dJ0CD3Ci4f9SXSSEbA
	 RogeFW2Xfc6KI5v2vz4ZGSkn4Km7FmUbT688dIR1M4S7zwets2S4GgqbXpWUBBC5TZuO1
	 HSLhpc4K9BLw7uwRo0QRX/cJh7FYWRGMNtoGhWRCOCJ5dK/CYWRZJ1U2ZSc7HAy7T0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=amXtRpzbLkTObSq7mI99bYQ84wPB4rgiz8DGtx1pEJY=;
	b=pPmKiSir+kJGMdV7GitpwnIJBK5OH+f14XnKyytfyLU24yLmUJQKGoRd9HX5wW7BdNT6
	 cJyRGSZxUL2Rf5BrI/o8jVE5isyfVC/z4ZUqyrMu3YDDonhPs9qJri9Jl1d2jbN7GKmGG
	 8d1468z7y6MZv+UpZK60e/zZQ2NiTyXOkcoQ4kWZypx8nkiWKPcmnEkRDyWdNFYmUxt6g
	 7kYNm8NGyb+ZmgT1Ckz4IX0BXqO6gpiH7mmvGbYWDLSMQXRuzqb96E2rPXU5zSZ16V6o6
	 AmsD/EdoOmIJYt4G89or0s8pG23UyKn79V+n2vUd92vJ6mvCPaeNEOq/iaEYaJ1OR0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="maWfE/n6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B0GsmPVz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E72606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E72606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=maWfE/n6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B0GsmPVz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZdI867014
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	amXtRpzbLkTObSq7mI99bYQ84wPB4rgiz8DGtx1pEJY=; b=maWfE/n6WJNwhha7
	BNvLsqeTL0NtYBvHkgPy41E3Z4lKXLwk0hqFP/alSuNloJ7pjTeujmyhPWVma3cM
	949M51Kqs/f8m9bP9XmOv4BZGRZinW8Z3s0ldjxg9/c8pbWilXQDkmHX9+FrPe0y
	UyMoBzwmkRYFsymcrIBFDKpPLPsBnlVA2dXLaeoUWFwP7GusgoXSSZPLSQ74EQ/Y
	4WSiStRH+wEajbMBxI4kGUXbIQkrp4twYJpvGWKrhXl+KLrhtwbXFZoc2Puj60uo
	PVpEwpapPKrmIzyww50dmVZPaHwsGGcNXKn87Wl9wXG07THLkEmZXS7873bTr0sa
	elcN9w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a0px-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:17:55 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so912638eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797340674; x=1797945474; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amXtRpzbLkTObSq7mI99bYQ84wPB4rgiz8DGtx1pEJY=;
        b=B0GsmPVz8FzjPjdEiKo3Yn/b1R7ut9wQe5ZBkj+XobsNltdmKcdr5pHABpN4Vc2myI
         oDDXgCmyKGtu3L+x4NYn34qV2Qvmi86tZxaoDp1jaKCoaZRhuD13Rkw2f9CrtgBJIIDw
         jTyJ6heatvpYkoMPaUcU3t1Br5HzYkj2Qy+SgidSz/R+EqfE7YP+9hH9wrUjrHloaKAB
         8ftWDr42UiiH4dtYxHt63V9CvOjXYtDG30QVywKC54xVvV/qe+s5p8Y8NlIuliyBECLD
         sUgAN2n2pxdzWTF5SiRyhePO06dPwz8XAy6b0snih3O5TGnIVIKI3my1ug0KkZW8a7Jp
         ZOyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340674; x=1797945474;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=amXtRpzbLkTObSq7mI99bYQ84wPB4rgiz8DGtx1pEJY=;
        b=PKmf/ruiPIrLlT50CWmvhHSVQvddQzI03U35uqLJIaqil74gADOc+W4QHJpktnkZ1M
         YRA8DG00qbjONjS+sz++ZgLbTj6/9NBc5dZEASvx0IsGJdd2feJqdiqtEi9YmWcsNbDh
         r6fPqT2UcEigeL3/ihcJzAClcaqQxJovUYhdTSlH6+rxJp5J5nza+2OTodOnQFqDCJD7
         QxxpeMY9SaW3e+H3wLicb3I+MIIBcl641DrL3y+0zK3VMk/Jecs6VS2ES5DrlIZvLwUS
         Mfet0Y4iYcyClR2zRfFMgzEcgOM2UOMA4LjXDrS6pDVUcs24K8oxz6W6EiLXiPgSqC/l
         yexg==
X-Forwarded-Encrypted: i=1; AL+hErHpDgLbUigu7XPu3TkncmVe8veR9XB1gSvX0W7MzULgRBg1qZ9cykk7VdsUWqzAsJMgves+whF0CmWSoPFZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHs5Teph4bzweFqWKEuyVO99lFgcmzn/Nb2cX42FOBu1eGf2prH
	u6z4Y1dEWn27wC6BYfzW2gU8UZepq0Pp4SZLz0r1/A/s5r58ku+bxl++yqV/+QCWetG4rNQczPC
	S/rBZRnhgKfX+OTIcUX6LGRF/ZKLtD4ZL/WZa+ADhjEUEvksTjz53LsMmgYzZfuYJDzs6X1Y/lB
	c2Et0=
X-Gm-Gg: AZFdTZdBnoMlKsRkwzcqTtjPDn6IAraxiYNRirdke2MZfypK3Js8xxg8L9Bu8YHAx0A
	9jRbeJ+3V8Ce/8matozNOFAY4iuf4YDGKten8YjWOGeKZNyXYFUUTVD1Gt9awbcB8W6exmPJF+Y
	m9JBJZQcJBMSKKpcjEZz/eYu7dXsmODbepGfa73yUUyi8vJKGzxJyiihFVRmwTetQfGvmuM25A3
	mjd/Kgej86PWje7HfC65I/4ZKcv3pUtwS0aL5psyRlxsaChck9zZyGO91yeV1Z+gdBDYa6m8TBm
	Qe9UYTDsjRr4VsyzOrTIsD6rg9g3PTg9rq+7OvZrSrHtBCTEUvsZhr8ctsfoIjp1WPMje+VJ11d
	hUoIo5NnC7gJBcIWVO72peeBWwAtR89hJlN7X1QQaaG5vCckXWl0F3Qho77Ux7e8OxsH7M1TeEF
	HthXLf3x1p4S8JidrYmKcyOBYVGFG8vmFFsamx
X-Received: by 2002:a05:7023:e5b:10b0:1b5:4eec:14e5 with SMTP id a92af1059eb24-1b62518d2damr8032242c88.6.1797340674197;
        Tue, 15 Dec 2026 05:17:54 -0800 (PST)
X-Received: by 2002:a05:7023:e5b:10b0:1b5:4eec:14e5 with SMTP id a92af1059eb24-1b62518d2damr8032212c88.6.1797340673585;
        Tue, 15 Dec 2026 05:17:53 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm3821438c88.12.2026.12.15.05.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:17:52 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 05:17:49 -0800
Subject: [PATCH 2/2] arm64: dts: qcom: glymur: Add EUD node and route USB
 connector through it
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
Message-Id: <20261215-glymur-eud-support-v1-2-e451f2cf9d09@oss.qualcomm.com>
References: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
In-Reply-To: <20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com>
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340669; l=9436;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=4hB7FsU89Heb/8jQoAz3MCGqHOEaz/u0Pjw9uuFm60s=;
 b=ZVIZByAVRYanj2lyFMicafetURwS3lTDBdU7VAi40eO6tbXCzHU93eWME8n7O7WpduL7EEW4/
 afwRzlO5pqtCwIttJdgqRdz5ZRcD5gJ3tZl2TP8L1FZHP/zJGOXrikU
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX4rMjcvQfUyQU
 6243R9HjD+N8CFjJKWYQznfuriSH+KH4o7AWodQeKAMWf+QXg6mJQP4EwotdW2jyIHd9FqoTioh
 iwhTPik5e8fSwD/tOZrRYfVPTY//N+36d2NcgNX9gofxAjhtHq/7cRcdDNoEVTsOWl23sK78m+D
 3D9L8gnkn3uUjpm1CoMwlg9kpOw7xlre/TaF0sAZ7bvW+XgWLXNXX4lohiScfT2OLME0SCMmtsI
 kjpXvEGlpRZarN/RBhEUXqBGJh1CXQi7eFkrOdF//fDEj+NmVXxdP7rhEfowhYocEbwY2M1FnSb
 u3YRfhtcWnLKDC/9uheb2WIXo42RvHY/X6jXg9gk4cRr2wEcq8oTY4eoE4do3hwRcVNWKUNz/fh
 sqOrEJcGG9UGyjIQW+Yf7GAofr/5IP0eImRzLI9kZhkPp0dIyYWFXL2GINRXTRu/YATbKH3U22p
 W66aUFsP4dVrgf6EbGA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b213e03 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=KcRC3k6ckFmlPm6vDmAA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX8Lw9XOhzr5u8
 GbLsEY5NEuF8i5x6v0gu/JRaFpr96Ckz5EMQRE/VF2pG72R5C0njpx+CLqpGpPQK0jF/R07BJR/
 vy41G60hcGMhk+EffShBxnOGWdhMQ4U=
X-Proofpoint-ORIG-GUID: yMYjyN1LruyXOvf4g5SGia69wyydb9lp
X-Proofpoint-GUID: yMYjyN1LruyXOvf4g5SGia69wyydb9lp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150052

Glymur has an Embedded USB Debugger connected to the primary high-speed
UTMI path, allowing the SoC to be debugged over USB.

Add the EUD node with its register regions and PDC interrupt, and
describe its connection to the usb_0 DWC3 high-speed endpoint as a USB
role switch.

Route the Type-C connector of every board that uses usb_0 through the EUD
connector endpoint instead of the DWC3 high-speed endpoint, so that these
boards can be debugged over their USB-C port. DWC3 allows a single remote
endpoint, so all of them have to be switched together: the CRD and the
laptops based on Glymur and Mahua.

Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 .../boot/dts/qcom/glymur-asus-ascent-qn10.dts      | 10 +++---
 .../dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts  | 10 +++---
 .../dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts  | 10 +++---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 10 +++---
 .../boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts    | 10 +++---
 .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   | 10 +++---
 .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    | 10 +++---
 arch/arm64/boot/dts/qcom/glymur.dtsi               | 36 ++++++++++++++++++++++
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 10 +++---
 9 files changed, 76 insertions(+), 40 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts b/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
index d2989f65dfe8..300892988374 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-ascent-qn10.dts
@@ -98,7 +98,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -227,6 +227,10 @@ m2_e_uart_ep: endpoint@0 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &gmu {
 	status = "okay";
 };
@@ -577,10 +581,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
index d8cc291c00b0..d278fe30265a 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts
@@ -147,7 +147,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -339,6 +339,10 @@ m2_e_uart_ep: endpoint@0 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_l8b0: ldo8 {
 		regulator-name = "vreg_l8b0";
@@ -843,10 +847,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
index 39d6706276b2..d84ffd8deaa1 100644
--- a/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts
@@ -154,7 +154,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -500,6 +500,10 @@ vreg_s8f0: smps8 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &gpu {
 	status = "okay";
 };
@@ -1090,10 +1094,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 5960980a67dc..9445b6cc053e 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -83,7 +83,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -453,6 +453,10 @@ vreg_s7f1: smps7 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &i2c9 {
 	clock-frequency = <400000>;
 
@@ -1065,10 +1069,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
index 1fe26850f490..589deb9f2da5 100644
--- a/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts
@@ -76,7 +76,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -285,6 +285,10 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &gmu {
 	status = "okay";
 };
@@ -670,10 +674,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts b/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
index cb74cc310c39..12fd56f4e932 100644
--- a/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts
@@ -79,7 +79,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -315,6 +315,10 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &i2c0 {
 	clock-frequency = <400000>;
 
@@ -714,10 +718,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts b/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts
index f2a318abb246..21b0ca180cac 100644
--- a/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts
@@ -100,7 +100,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -369,6 +369,10 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_l8b0: ldo8 {
 		regulator-name = "vreg_l8b0";
@@ -930,10 +934,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 
diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..23a4372e56fd 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -2550,6 +2550,41 @@ mdss_dp3_phy: phy@faac00 {
 			status = "disabled";
 		};
 
+		eud: eud@fd0000 {
+			compatible = "qcom,glymur-eud", "qcom,eud";
+			reg = <0x0 0x00fd0000 0x0 0x2000>,
+			      <0x0 0x00fd2000 0x0 0x1000>;
+			interrupts-extended = <&pdc 15 IRQ_TYPE_LEVEL_HIGH>;
+
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			eud0: eud-path@0 {
+				reg = <0>;
+				usb-role-switch;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						eud_usb: endpoint {
+							remote-endpoint = <&usb_0_dwc3_hs>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						eud_con: endpoint {
+						};
+					};
+				};
+			};
+		};
+
 		usb_0_hsphy: phy@fd3000 {
 			compatible = "qcom,glymur-m31-eusb2-phy",
 				     "qcom,sm8750-m31-eusb2-phy";
@@ -5227,6 +5262,7 @@ port@0 {
 					reg = <0>;
 
 					usb_0_dwc3_hs: endpoint {
+						remote-endpoint = <&eud_usb>;
 					};
 				};
 
diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index 574992103161..616eeceab793 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -114,7 +114,7 @@ port@0 {
 					reg = <0>;
 
 					pmic_glink_hs_in: endpoint {
-						remote-endpoint = <&usb_0_dwc3_hs>;
+						remote-endpoint = <&eud_con>;
 					};
 				};
 
@@ -413,6 +413,10 @@ m2_e_uart_ep: endpoint@0 {
 	};
 };
 
+&eud_con {
+	remote-endpoint = <&pmic_glink_hs_in>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_bob1_e0: bob1 {
 		regulator-name = "vreg_bob1_e0";
@@ -1028,10 +1032,6 @@ &usb_0 {
 	status = "okay";
 };
 
-&usb_0_dwc3_hs {
-	remote-endpoint = <&pmic_glink_hs_in>;
-};
-
 &usb_0_hsphy {
 	phys = <&smb2370_j_e2_eusb2_repeater>;
 

-- 
2.34.1

