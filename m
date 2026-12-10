Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912953;
	b=OVGSWYwEbV3dxotLhkok3+pAEXtrz7LMWBhjQy5MISvdxgxsyymX3KP3wbFJyN2CQouq
	 dAeu/1K+YDNalQIT5W8PdmEeoX1LlsaFOrx0psBsv3G4YQhF1lnE+2YmokpgDXo7xlzhK
	 xNGs82y2Yv4ZDqlCXwXBj2hOsDfjwKuusDnYCuDDTHppGJ3xCr2EfNbBolBMFpYhprvby
	 R4KzlxqUz76wYiOVpiApc9iJwZ/GoobI4TcRd8bfhh4Ozo5zMI+sNX6sIZgg+/rf9/qeL
	 hW5P8CYyDBWCWy/RPp3RBAxVcCn16pm/s3/T5RClhqx4ESNCIwjmZcC3qMMB3AxWqxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pfdujUbDNWTzaA22G5wC44Z6V1EUv8VpYdzWPTpEZ4M=;
	b=ZQUo5I+QQOj0hWucEclOSAowZbnEt2tjfL2RrcZq71W/mR81vbvxdnER+SJgPwyxYCwE
	 SMiobMT9eVjACc/RthSxsD2oX6rBDfNfo0nuNOJ3sIAT+QPykaamDLgY38VZzaQbiB147
	 ZIAo0JkDp5WRs7ATHaxBJ9+fQ8f0Idxv8uEe+Ntk+iEvBU3HXFf/AENyUxegREvyMs2SO
	 ra1mURFx7iiKsEkw4TibPfW9IOvPEDXkKc5kVwQMN5xsJEqz7nC7gKcHcAEXSI3QBGPka
	 hkHJ3hRkmU9NgJPqd5O1ImSVzCqXwwWJs6uXoYUaKVaCYwd8bfcCRyx7u0Erpv07Jyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NnUA9hVP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEeJ+6Sj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A0B606A33A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A0B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NnUA9hVP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEeJ+6Sj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrwFT1715442
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:29:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pfdujUbDNWTzaA22G5wC44
	Z6V1EUv8VpYdzWPTpEZ4M=; b=NnUA9hVPM99vUTaQQWadFp8qOqrqZ4BSJ7doPV
	Gef9e+DXnmrvyMqQWd2syKVUbo53oTZTZSXVDhaLeS6QFz5EVhtkyti5rPEtbXlm
	zOfaNY3Ea6S/kT12EGWcy2VIL/bRZ560KyPobWpWeZPX4vhdlkifStIUsS8VoxDq
	ZBUC4ctkFQx66RDMQmjUfvJK+vGBXXk2FR8Vr4VjdCN3kxEFMb7LcsUiTL/H/4Lo
	ZMnTNKB1BWJ75puQjg7LntAxyF1B0Qil9GMTFcNGhHZC7S02J/YkZH2Cx0d33tck
	SYPrIYSjBgOkN5Hop+YbvllGlCTrFMzS7yBBknr6bpeiKC5w==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd85s2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:29:11 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921d44e2cebso8444316d6.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796912951; x=1797517751; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pfdujUbDNWTzaA22G5wC44Z6V1EUv8VpYdzWPTpEZ4M=;
        b=IEeJ+6SjXaUOJGk+/cIGqx4eD9sV9VW9aZWTTjEXBCjxexEEWxTnnIDBpudmW8urzF
         Usgv27zyJeYZ8eMggYhGclZn5qCNFm6whUuOdEWeP6sjLGClOJaT0B7VlUqZ5nPbQlHV
         FENZWZD5gyZ7Oz5MTOuGUhF1dRslnUboECfSFM2r3uMfYcypSE4R9rsHsazEVcqLLWdV
         7SmcRdjL6TtMhk+lZOFj47k8Tw1TtPMyeY/MKqHXI86AWK2YkCCtiY6CaizYzTnEApUH
         vH9FsG/o9YqA2BssXDOhUs6bOW1jLTWnqSNRFqMhlNfw6f/0vfqlZrGdHBk3lwlgNZ7i
         MUXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912951; x=1797517751;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pfdujUbDNWTzaA22G5wC44Z6V1EUv8VpYdzWPTpEZ4M=;
        b=RZgZ/ZBw0GDf0/Tmz1Kwi2XXkX6CuyGJI3dQ4m6bd7Xpji3yPKcbZHUSv5i/DPN82q
         e1NagrgrM8W4lI5p0CF1ebU3roGZzb5/ZzudApG0UqpBgzZ9hSVuhsQ3PcBf+hA4erMQ
         ddTUJlprqq2sQxEbFHevqUKRxUYVvZ4NwB3FFERKGtzOXrpN2kpZe3YD0oas1mngKJYN
         lvYJGsbsBKgraondItPKXCCcwC4f4vc5CYSmMGkLkrHg1gbgRSu3eO7VDJvF+AQRQdoD
         bbfUGCKCTa9Fdd2FDw4rkcAZ2ZWT3ZubpvcqCvFhZiEfk1v51nG9Sk8fcqIPb/zJ89D3
         X1Vg==
X-Gm-Message-State: APuU4Z/Jhve3NW+rhC35nDRyW0YSNwdy7/U6dUP680T0pCQuuR2c7jDW
	KbgKOL3No9EobvOyPARWn6nV9qSmmU1bNpXF8L9E9u00qq0eLAsCCE1KH0C0GNU9CZOEoDdfesc
	ZZ9UJSrONBsVjNtjDKkM5nseFJ+1MWVOczVtKUxwbgH42mGp+qMPVpP5nz3e4tG5BAbIM
X-Gm-Gg: AZFdTZcVLyxQvGa69XNBZtBTsw8gdDaZ+7sbjeSpGMUNecUzI2ZqhmYR/fAWBAyvcE+
	6shaZ948mNLcQwzc3Rvmy9AL0PraMUtUU6cGfQgDpOdknh4apjdJSIsnkHl4aqtf8DRqzjmVCS6
	ywS52XYT6ftru68Zxdhoz8/0MW8At3HysWw6ff5v9iiSSD8pPnYiEr/WEEeptQx22GFWxymviD7
	AZFo7p2jCzk0EjZEZFQZ0DUdr0EOfIVh3jeq2Frz7thmz1VJhewP7QTTMoqEI+jwJZU9Xlb3aME
	KMBJjZIG1NwdFJKlnEQx72BoKOtPyiXMbBP4bkgDmblJOlFNBb0U39Q3pPYfCyyLcmI8i7uWrsQ
	RCWQDgwmJhiydpDtYCJfPlFVumR2zP7Xp9ZVGzmh/AYJtez8MeOSNPZkP
X-Received: by 2002:a05:622a:1b22:b0:55c:abad:a72c with SMTP id d75a77b69052e-55e7da42533mr95056671cf.56.1796912950629;
        Thu, 10 Dec 2026 06:29:10 -0800 (PST)
X-Received: by 2002:a05:622a:1b22:b0:55c:abad:a72c with SMTP id d75a77b69052e-55e7da42533mr95055961cf.56.1796912949831;
        Thu, 10 Dec 2026 06:29:09 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d4c7fsm66164635e9.12.2026.12.10.06.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:29:09 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:29:06 +0200
Subject: [PATCH v2] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add
 touchscreen support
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
Message-Id: <20261210-mahua-t14s-gen7-touchscreen-v2-1-74714a7813af@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6DIBQFr2JYFyNqUbvqPRoXCF+hqdDywbQx3
 r1oL9DNSyZ5mVkJgjeA5JKtxMNi0DiboDxlRGphJ6BGJSZlUXLGCk5noaOggdVIJ7ANDS5KjdI
 DWNqNvDpz2bZDx0kyPD2M5n3Yb/2PMQ53kGFX7g9tMDj/OfIL23//lRZGGVW8apVSVc2a4uoQ8
 1cUD+nmOU9D+m3bvh6qd6ffAAAA
X-Change-ID: 20261106-mahua-t14s-gen7-touchscreen-9f6356c88b96
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2503;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=i2YSTryjUI1rhwjZrtVgOznbtXCM90oWi4jwK/tOEpo=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGrczWANpDZeTRYrTw1ptPHqBA+IW4ovDVPN9N
 iJ2plgCtzyJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxq3MwAKCRAbX0TJAJUV
 VmEeD/93A/JtS0GK6reagw1NB1sucCrMSnFCmgM6keQnrwNyArJJ+LMR8KE+ErHCfaBpiGB2oSX
 gmQzshy7KfO0l5Po4wNj4VNAtTRuaetj3bFL0e6hVMvBMpeectS2VJ2SFSTV0UhdPhCyIxaUZXE
 PsKz2CU3IxpPavVRwnMNYcKfYozeDgzMhxaQzC86bU6Q2jWXQhesGB0iTBXHjmPYC4qyKt2IEGS
 1Vm9nMOTtK0yPgd76vyA10e+8TFsZsVbkjvlhfVI5AySu+t1kwX5L3DKFYkdCWD/DyZr31ka6kP
 j3VHoow6Gnsm39fJPa0/0iolh3QAJZtZI0dTNwX4POyCrH7ofafDHE7mHDgjdOMfqn57WJsk5is
 YwYYLXxzJzTxruSnhx34jKDT4+MyN2rN9YWKFXnSsY1KaMRwahY8ac+UKwBr+pSqtVJfwkNvC+H
 azc37NQZWz8Whk1hFEgn8fbwNGD9EzgBb4NyjUNMJkULmVZU6G0wzqjbD/SjAnGZCLwaLDcxROo
 fAVKCZp79F/dr1nolrvy+aHfG81Vkpbe44WWOn5T2bM22wYjnwgGAbopn0duXpdVIktd2xGuBQk
 sctjLsntkaBidDq+wIOTZRDSXrhU54Ekv4FYbkWDYbzrCyGOHJvyoh8TEAsGkidHBjCr+WKkgSC
 rGlsw6vOffBwBTA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: ZwkTuk5EVfUkntv520iwUW74xg4Q7DXt
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ab737 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=4kLBWA6pSY1inCBc7dAA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX4Quic/i41Rh+
 dNqnj2BirA7vKkURWWN4q5Lw7xbs6psh06acE3q0s6Lm9pB8O0FNqOexqH8KKqnXaZknvBVPeov
 wGnuyuKRIAApyUn9n3ddq5RzI2O5ACc=
X-Proofpoint-ORIG-GUID: ZwkTuk5EVfUkntv520iwUW74xg4Q7DXt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX9DN/X3UWB/pH
 NSH0bbWX1nwvoBdfe613NBz/orTnNdEqP52ALB5MNSV9YUfqsow9L4WEhG6dePpNWXkbRTjS/L3
 B5Mz77GV02EMW9jb2KyU73Mz3Xmc3QxI/N3V2s46rEOcnKURRRQ9wys9jX+Ioa4l62ADUzTQEbK
 8TjElepw8AhfUe9TxhsdofB2IyA1453oaMEKKeOCoFjB//HdCCHMAQRjqZ724Jm3jvwI/Br2kVX
 3GGctp12Yflko+q+UgdWjgba66aNfkMdbV6llCpyjfrERoPR5bc2DJ3tN/THjVM2HcbyALbqso4
 1ujntLce6TpMW4ZhKhb7C9Z8ANXPrxBLQQSR2GtL2gHJIUcSh/COqD0ixmAoeSSM17u8crkzbYr
 DZ1nAV4rEREJS4u2LeEyGrGCByo4cfnhZaO6I5G7TDe3J02DFgxOVuTRzZGQyk/5Wl1bDx5UPq2
 vVzySmZF9Nx7PFM3MQA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

The touch SKU of the ThinkPad T14s Gen 7 has a Parade TC3408 I2C-HID
touchscreen at address 0x24 on QUP i2c8. Its interrupt is GPIO 51
(level, active low) and GPIO 48 is the active-low reset line. It is
supplied by the misc 3.3V rail and by the 1.8V L15B rail.

Describe it so the touchscreen works.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.

Changes in v2:
- Use the specific "parade,tc3408" compatible instead of the generic
  "hid-over-i2c" one, as requested by Konrad.
- Describe the reset GPIO and the vcc33/vccio supplies, as required by
  the parade,tc3408 binding, and stop forcing the reset line high
  through pinctrl.
- Rebase on next-20261209 and use the renamed vreg_l15b0 regulator.
- Link to v1: https://patch.msgid.link/20261106-mahua-t14s-gen7-touchscreen-v1-1-d638ddd34170@oss.qualcomm.com
---
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 37 ++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index b03b74ffcef9..5d6e79888fbd 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -612,6 +612,27 @@ ptn3222_fpr: redriver@4f {
 	};
 };
 
+&i2c8 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	touchscreen@24 {
+		compatible = "parade,tc3408";
+		reg = <0x24>;
+
+		interrupts-extended = <&tlmm 51 IRQ_TYPE_LEVEL_LOW>;
+
+		reset-gpios = <&tlmm 48 GPIO_ACTIVE_LOW>;
+
+		vcc33-supply = <&vreg_misc_3p3>;
+		vccio-supply = <&vreg_l15b0>;
+
+		pinctrl-0 = <&ts0_default>;
+		pinctrl-names = "default";
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>;
 	pinctrl-names = "default";
@@ -986,6 +1007,22 @@ tpad_default: tpad-default-state {
 		bias-disable;
 	};
 
+	ts0_default: ts0-default-state {
+		int-n-pins {
+			pins = "gpio51";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		reset-n-pins {
+			pins = "gpio48";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+	};
+
 	wcd_default: wcd-reset-n-active-state {
 		pins = "gpio191";
 		function = "gpio";

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261106-mahua-t14s-gen7-touchscreen-9f6356c88b96

Best regards,
-- 

Abel

