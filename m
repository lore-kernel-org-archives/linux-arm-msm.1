Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197670;
	b=Isd4DkQdsP63YmRm2KcSbuHbrPTUHJyQTPjPmS/+b1dvprPgKUd+B1PUAC/kG64h13Kp
	 qgivlVUbYSKhmM+1fnWI31bDQWvh/BwI9bx67tnC/UHyZrVuYWf4UUWG367JA3ncz2Usr
	 kL0iJoBWwg7LtFMymIG7QDcdcNBWVpGDsKTQIik//DH60hx3nEUiJO5MGIX/4SvBPgdLC
	 j57KIoA5lmNR5JpeR1f/xNYNSzCC1zuggtEMmhR5aT69ngNgy53HCKZSd0lA01E7MVCQw
	 J0tqDqQXSl1dacyE7D2IvS/QW08mTEtUu72D0aB8YaHOGkv1cVsn9zxKN/nmANbcDyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ks9tfaDPaZIpF5tOYeN4H1PdJSmQvmB68RBtVP0ttTk=;
	b=Zl3LwCtVSq7FH36j8eCxd5VXklPDAAHodsCbmkqNNq3iIffB4TltFi9ynYgKjN7TCMiu
	 I9QJBi17vZOYMoEt/Exm4hPgLI1/cz7ltCUgHVSIO0HJWl/r4QrGjHdpvLKkbN40fk2M0
	 JpMqG7+dvu4kZVuX2biHrF+x9vURZ7hNCb+czJfxlKww9H9AMqXKQjS0AqF6uvMVPahAq
	 zPwxWpAUODIK+KiWF1GuMOo8mEz765wk0EOy7lAKmbu9RAhGabDMxMETaxyolZUqCypyq
	 IIoL0GzQwcZkSxQZ4d2RtQjWa8dmLJQZ+GCojNRsOiGbka1IRVh79VAU3GFz6Q5NPPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVs46bnv;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BBB606A33F
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 21:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2BBB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVs46bnv
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5588e01920so364260266b.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 13:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197668; x=1797802468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ks9tfaDPaZIpF5tOYeN4H1PdJSmQvmB68RBtVP0ttTk=;
        b=kVs46bnvyEhmgxFKdFpjyuEtqrAQmKHE5KClFefv1DYQecueYay60YtlnruxXiRtQQ
         pMAW4ws7csebCG9I/gdwGsoPVktHKyCDXTFjym1grchxkdVEkmcBaCV1Mmmd++sgFU6M
         U0sP7cUlVUz3G9BmEvpNdGQ9RbkGBYAKY+KJ7ejtX2TQyTIWTQ5xZvCnUlx8hTEG+Gpc
         sKOIK7yHcnqzI6fdnifdqyc6TYtbEXMQ8Vqt5qh8gKEtrzkGkUPoG/SNL/eA7EWy6Cdk
         D4x/HTBWm/HmUuXlzOejnG04z8ejUAaJeUuHSn5n1ldQy8pk6r/jS0IMm0Ny+HBF3buD
         9SuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197668; x=1797802468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ks9tfaDPaZIpF5tOYeN4H1PdJSmQvmB68RBtVP0ttTk=;
        b=oYRl0ZxExR7SG0YL6IAxf95RawSKBP00pNGiMLr8fsJSPo0JiioNxw7r/Vjd8kE2og
         YcwwtswqMsmLlNUMn8uR6354fx4vE7rZutTmdFS4/CPSFmC6xd4kVnhggR8xvc2YMjyB
         EboEhR37UHFgvvKQndf6t5HtTsB++xc5Fk3MrEYIPRbxq9M/GfXRb+aFHDCC7ed0VDc9
         +sMEoncdasefOWLvhVYpoJLCIgKKxtjm5Wafk26x6vhcTxcLyvAoUoeUaOH5g6AZYMNV
         GcL/y8foKZF8ijFFW+rzJdieoxTP5xrVUBqsxnGVXw7OecgMk7SK9RC04JugvLPS/UhI
         tkjQ==
X-Forwarded-Encrypted: i=1; AL+hErHlirQ1HBQvMwmKnn8R4KVdHE2wMuOj0ZkANK3FZ9N2zmgoGtYg6nv14sMpi7GWbczvHJB9dPuhjGaa3t1c@vger.kernel.org
X-Gm-Message-State: AB4q+uE81yc2uNGyzF6xF3GuYF+YPp3fRYLqivN8Akhr7HNDv7Atq5Q0
	8b0v5INEbRm33ccg19uH7Oc/osSxJdRwaqfwAcheHDejUd9ntLhATeY=
X-Gm-Gg: AZFdTZdUFjLwMpmQjtHWO1nJkjf5d6BYLlRBN2SU9jyBk7museZGIJXXCi6anTMUYa0
	TuunQCr2j8yvJhEti3FsAOmbdebBYOyBIXETVONHScDmMgzG+i5pbtBPhWciWlRibsiukxfQsN4
	7We3ivIxsHgQXUKQzfra+/86YlGKQhCIIMX0OKNJyz/raEcQbgWaQ6ULJjoEUK6BvUhC530fvdU
	SxChvIgA/8HC7Wp3XL2AJWxb6jPn3O9iRTLnsIwTPIzbyEx+DvMSns074sLFnvy0zwDmdW/Eljt
	eLmhOegw6uaIq4YkhpqP2gHfo0jRNB1erLTSHMcqxfRK5gMVQZxK70ceCc7jDw4x58iCqActXW5
	CeQ1mf1T+3PzlnofqfhhA/GOGebBspgR91CUe3vUuBaneZS3/qiHwPoyn5tVWN80ZeYsclf46ad
	XfQOhZ9kwxMiNDBUCp/vfhh4bDE0J+gotwQlCvYYv0F98k6D9CUlJ+TwRaFQNEXXfvbc+FH5UPn
	JPNdD+riy7GZQOm5skcC2+hUxkyTZiNGNgt2TxsnyggCLvRUV6TtuHv8gHmVBPfmORDsmeEUPmW
	xSnILYk02ICp2WSsGYzd7R5UBHovb8RsV6VqHRwi3rMKmxBfMpG8yyI0ffjLP7Vw/m+naqXhLwd
	hitw4MfDq39vDBIwLEY3x7tCg/aXqcz9Zq1FEpA1a8RKRdgvyK3NPkYOSSpZGV+z0RUMEjEZv8t
	HI2so=
X-Received: by 2002:a17:907:2da0:b0:c55:6a04:bdff with SMTP id a640c23a62f3a-c55e9e3501cmr396277766b.19.1797197668190;
        Sun, 13 Dec 2026 13:34:28 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm102867766b.0.2026.12.13.13.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:34:27 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: qcom: sm6125-xiaomi-laurel-sprout: Enable Bluetooth
Date: Sun, 13 Dec 2026 22:34:22 +0100
Message-ID: <20261213213422.81366-3-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213213422.81366-1-majidhhdri@gmail.com>
References: <20261213213422.81366-1-majidhhdri@gmail.com>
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

Enable QUPv3 wrapper 1, UART9 (with GPIO 13 falling-edge wakeup IRQ),
and the WCN3950 Bluetooth controller on the Xiaomi Mi A3 (laurel_sprout).

Although downstream trinket DT labels the chip qca,wcn3990, hardware
reports product 0x0f / ROM 0x0102 / SoC 0x40070120; qcom,wcn3990-bt
requests a nonexistent qca/crbtfw12.tlv, whereas the stock partition's
cmbtfw12.tlv matches 0x000f/0x0102 and is listed as WCN3950 in
linux-firmware. Supplies (L9, L16, L17, L23) follow downstream.

Tested on Xiaomi Mi A3: hci0 probes on 4c90000.serial, loads
qca/cmbtfw12.tlv + cmnv12.bin, powers on, and scans BLE/BR-EDR devices.

Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
---
 .../dts/qcom/sm6125-xiaomi-laurel-sprout.dts  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts b/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
index 139f2b401af5..766bf9f0beec 100644
--- a/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
+++ b/arch/arm64/boot/dts/qcom/sm6125-xiaomi-laurel-sprout.dts
@@ -21,6 +21,10 @@ / {
 	qcom,msm-id = <394 0>; /* sm6125 v1 */
 	qcom,board-id = <11 0>;
 
+	aliases {
+		serial1 = &uart9;
+	};
+
 	chosen {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -324,6 +328,10 @@ &qupv3_id_0 {
 	status = "okay";
 };
 
+&qupv3_id_1 {
+	status = "okay";
+};
+
 &rpm_requests {
 	regulators-0 {
 		compatible = "qcom,rpm-pm6125-regulators";
@@ -556,6 +564,21 @@ panel_vci_3p0_en: panel-vci-default-state {
 	};
 };
 
+&uart9 {
+	interrupts-extended = <&intc GIC_SPI 312 IRQ_TYPE_LEVEL_HIGH>,
+			      <&tlmm 13 IRQ_TYPE_EDGE_FALLING>;
+	status = "okay";
+
+	bluetooth {
+		compatible = "qcom,wcn3950-bt";
+		vddio-supply = <&vreg_l9a>;
+		vddxo-supply = <&vreg_l16a>;
+		vddrf-supply = <&vreg_l17a>;
+		vddch0-supply = <&vreg_l23a>;
+		max-speed = <3200000>;
+	};
+};
+
 &ufs_mem_hc {
 	vcc-supply = <&vreg_l24a>;
 	vccq2-supply = <&vreg_l11a>;
-- 
2.56.1

