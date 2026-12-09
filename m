Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822413;
	b=EiGwCwIAXCWctrju1JIxacZDNakEGFj0NAf1RdEpBx8xPhq6kFUZTnJKVdA4DxDRZqUd
	 MIX2miRDV7LLqIO/vdaQ6aLQiHWAkH3t3Ko99c+pPgsxqdDNOFWgplB5QnLlWjTS+tRLY
	 HoDiflh7nS85C5fy+U4w8/wYcUzm55m7J3gwreOxxfx+zunW5m+XElpPrke9yOrMSAVYW
	 jB7FjRn6cepuwsHKceJdwXc2mfX2w5IjQI5lomzp+PzVAA392DAJAbXntcl5abgZV+T/w
	 xcS0tFvyJWFLmwg2UVQvGqf6jHp4KET4Y2UIhAqoSJTMFwdcvDht1Xa4ZyJ3V5QZh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
	b=RTN9Jd4RCBkb+6o+H527lx1oHTr0OLYGJuJqnRPXqDA47RggspifkiGVz/oghHTWqMgB
	 KE7VdhEc1I6ph3Pd35tjtxbJLc9DCLoSElm70jZuz9LjttYkj4XQgmHoF2yeDpWuCiSBH
	 BrAQKKiwywAVV00CROJnXeXl9hucr2Tu4h7AzU4UcArtXYf8uf05koW1MQKwv64yD5lsO
	 8xJXNTNsJkC65kgUuDmhXRKPF/BlzpBacmjiMrKYfYOh3cKfmzcilIAFqSb1uR2x9aBO9
	 XyD0CeqxY3L4A+W38MC6I42Oa1hz+/Zd/EYbfavEhD9WXzyBByGPvEYC+0ib/LUU9zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NbgV8b0Q;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0E2606A6AD
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0E2606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=NbgV8b0Q
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6ddef424972so748250eaf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822412; x=1797427212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
        b=NbgV8b0Q5OEsAgB3Sxj+BEpKR9lTqAkDohYtB4PngKK4MM78Mww4ENP14GeBbUCkff
         XowXJ61WDqO+nmF5K9inHo5Jvna2TWGF2L7bvSaLdo4iyWr9GyYm5LE9uzbsvr5ECCU2
         uWgdKTzsnjCmHQ/e0nIUrJ9JK2zy9AR9wrORm+UBzm+ADwwXHkWYe3FKQEW8s0Lx0K0N
         wDd0mHRQ2lmnsULxOSwH88QtcLU+B2YP/+h+cmCZouBVVxgsRsw0L7NTqNWizyZCagpv
         4I6o96c6Vrpy/f/aYz0CF/QMD1GzJm6/9dESof1xVWPx/DJxN5lYoOOJZVuuR4Pn+TdO
         N3Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822412; x=1797427212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wNFqZpL3A8DLLU/BKvp4z0UPpM9//yN33ySlT8gnsJ8=;
        b=n8/zKsFcmN81BGx7EkLqkTN0wjzR9w/vR6hPcxt3YY0ZmgdK55chT8pEHH6+C0mm5c
         UfagPD8Lh9xBUxAUOmfX0T4iupvZ9/IxynmUnnqqHK6/O8rpPBBBDSid5DN+7sPgB+WL
         GQWIj0/fBT8w/SWpJjCBYDIlM8zxdMW0IiiFp/7PBoqsrAMWXJdbVbZ0ctk/KG9LOtF2
         cqMnewoVPlIJLxFtCRTo2ROVNCrA9yw7R3bPm0DaM2xnQQfDHQp4TujEMnSCJZbf9IvL
         V4wjHNvuapKMEzTCNv7JALNZy+7qKk8hC1DkYZq+feabGnL1S523eHzXO9V5LnEgLwWN
         P89g==
X-Forwarded-Encrypted: i=1; AL+hErGNCipMIbOWGt6Sa1Ex19d7dnU0aDu+8XaKODtfcX07rU5wAoNXZ2r+isgqwtUQ9K1MqD1V0NzTJ4SGQPuA@vger.kernel.org
X-Gm-Message-State: APuU4Z/YGzLeiAgGcywVYNCaG3/Dr/qwUazzple2i3KoFFg9ReekuwT4
	c3VMaKN6ziKVfEcOT7OD+m+NQmm1Clcqxhv0V9b/rj5tzNuaphwgKbWs1Rl+KEWAQuM=
X-Gm-Gg: AZFdTZfGthI+arrKl1RYBfcurBnRqIhfPA6obGG8CLSewHjvPFQChDhDQ4r60C2Jgcg
	TAD/Ej5El9qfLuWgRIhzQXbRtNeuoafgb2KmgSOROtvpsnrPE/sKcdyggRbQH7vj3dm20GkEKsc
	DgUBQ/SM2B9MN3SWWLxQ9vket30wKfXFXq3FaTGiHYYcYO3uFl93io8Zf9xZanh5LJLBTrRmufo
	Gc0M8NCDKCc0rKsYmQ0tx8pE+nZwsv6WXj+BzAQxmOaM8Hoj4Zl96WLfjXWq5G9Ynm4pfamdjfL
	siwQQ/uLCFvQCltzPpeGB/MGr+3TGn6j7smNGZubd6it0Y26dGO5pwO+VS5cDPsNr86O7j0t2fs
	wjHUhlJ99G7G7Q3+Mok3AF9Jc+PSeNEyYDYxjMQIj8eKxHFwUnBxNffK0zGKRJYncp+f3F4znK6
	z2hh/ogTrqst+Isz2dtOaS+B1vUT/9Iijys+S0P+ZvUnK9nOJGIujiKH//rNAgOVFOirFuv/aTZ
	idFIkVlFVmAYTk/qgbJxH/CoPqGc8/snf1z4ByQS+BKoQD77BWNnzl+p5160DcKeTp3gLtZFO4J
	vudb5wMatcBpD1gR+p/VGE1OK8td1SH4QuQE
X-Received: by 2002:a05:6820:a70a:10b0:71b:87ac:6ec8 with SMTP id 006d021491bc7-71c2959368bmr1310031eaf.6.1796822411960;
        Wed, 09 Dec 2026 05:20:11 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:11 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Wed,  9 Dec 2026 07:20:01 -0600
Message-ID: <20261209132001.1163105-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209132001.1163105-1-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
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

Add a node for the clock and reset controller found within the
Toshiba TC9564 SoC.  Also add a node representing the fixed
rate 25 MHz crystal that supplies the chip.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - No change, but Sashiko might warn again about an address mapping
      issue that is resolved by a series currently out for review.

 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 6cdaf5d235461..dc62fc487645d 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -49,6 +49,13 @@ mcp2518fd_osc: can-clk {
 			clock-frequency = <40000000>;
 			#clock-cells = <0>;
 		};
+
+		tc9564_xo_board: clock-25000000 {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <25000000>;
+			clock-output-names = "tc9564_xo_board";
+		};
 	};
 
 	dp-connector {
@@ -979,6 +986,14 @@ pci-ep-bus@4 {
 					#size-cells = <1>;
 					/* Map 0x0-0x1fffff to BAR 4 */
 					ranges = <0x0  0x4 0x0 0x0  0x200000>;
+
+					clock-controller@1004 {
+						compatible = "toshiba,tc9564-clock";
+						reg = <0x1004 0x10>;
+						clocks = <&tc9564_xo_board>;
+						#clock-cells = <1>;
+						#reset-cells = <1>;
+					};
 				};
 			};
 
-- 
2.53.0

