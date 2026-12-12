Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109877;
	b=Yw/80Wn1L65CcAJagWFKb4eV8/uYvZC9v96Ta51+fd82t15XEbIga60dV3ap3TC+AFTC
	 TPZi+Cb29zJ1BQb3TR48znyQeo2IF86yM1ku8/9XxSSxchygDwpfblVWAZt/h7DfarX9K
	 tex0O4d9KbKbNCrRvTIE1fWTou2cMUC3ZuYRYxDRGMYeWy4Hv9wgVZy3XDW6IQ+g34Qrx
	 OSzDpHpCRL5vrvaKhQ80MAja/iqzn4dGa8GwU8C1xf4+liiBM0Pkat3+E0IogUdA9WZLB
	 L2updhvDY7DseA41NqUUhb00P84Kup4ZW3JFJfdFF7n3PWIs6JqwuJwBRtORvI84UUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MdNEQd3HMvENh/IgqtG/m4Q49EYZFJFU3/CMoJoYVGM=;
	b=hl1kGe8+pR3v2Xm/ttfRbzMwYv3c+rq9uUFNjECbPA1QBsVArMuOAWVlAYJUqFsHl51/
	 ugaS2aWqRxWf5P9vWsovXqksCSfpsfyAjYJOmKdSnHQlCBoVDEoDU5VRUZN0GBVn5ENuv
	 qhRGoja09hFfs/XizdMZOqqRCyyHkF9xJqiUBwzgTOh0lyN/6JD8EPf6Mm6IEgvSsgoSm
	 2pUGT2oFaw2ZD8DfAd+M94BHxwTqDBZA76w+VCngtG+dlIObBkn209oA1f5uyUg/4qEvJ
	 kJRcpg3xOEqB77TZAzghQqvXE2UFasX170ydNvKUY9e3EdWHgHgTqWS5DF3GpmUUIKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBLLc5Fj;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7F1606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBLLc5Fj
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a9be758734so1061063f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 13:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797109875; x=1797714675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MdNEQd3HMvENh/IgqtG/m4Q49EYZFJFU3/CMoJoYVGM=;
        b=MBLLc5FjTz1bty6R24ciqxELgDhql2y2Ydcc1AO1ujGU5O0wr7pSSTBQmPVZy9YTLM
         nEmb/UJCMkePXUQ67O9OvzE5LzEAUDe4QyNV8OxcflARaeu+OC9ybBF9vcZBX15xpxF3
         kmnCmYpgzWzLT7gQSsXNR+qUPEw81i4EDuLprrAxdKexioT2lNxbUdG1gilNsFi/HoRL
         M0//vjKMltJLhLZyPhJMzaPaHzRHTq2ZiOcZAQOC/lpIPHjkLvR5toAqBP6EQ0n6gS7u
         GQxdeGEfgvWJYE5vQQRWcpOEyvhAXfczPUqXROU9rTwgcRcn10CuT4yJy4fTbVsogpK6
         FbdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109875; x=1797714675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MdNEQd3HMvENh/IgqtG/m4Q49EYZFJFU3/CMoJoYVGM=;
        b=JxMBdeYqKumWNPk7JEodAfH0kP1ZzrsvtxFT8lswXYLpQIL7koctzgHYDcTbBFFf7A
         I7F9Z2/+8K8rHEUbPJtydRTqtbhRWaZ/oigglmna1GVAtfmJQiAiTJeie16hBud3Ca05
         MPwd6z3bq1p2M/anmEjdckmxh8o4cpMwhV7zs7Am0BXoDfrMmMKtgk2AAiIk2ErdKcM0
         Ipt2abv8N17OPCJ2tjzGaAjI84aEQr9e6qVZBj2vbCKo5Chbk0pJyU+dnO2qAlDTve1D
         Akzvlp9W40Fb2J5hZbwD6RBQSqbLdAIUql6S/4UfcW6qcYlJsPclaRElTW9Q9mWUlYwE
         EV5w==
X-Forwarded-Encrypted: i=1; AL+hErEaz80ly+GD6TVoGqYDvniW+5euVNuPucDJb8T1vV/rNff668/NnbtBOMRVKEzsD3j1gSX0NYmqXKMRD91d@vger.kernel.org
X-Gm-Message-State: AB4q+uGiwVjC+Ncae3RYrH3LxXYYBtZIMpYzVbLYQVX0OPZI6cGSfpLH
	HqmNPzKLmUjSPXwANbzqJxBUX+YvhAVnzRO6V3z3839PNugxY5Fu6Ipl
X-Gm-Gg: AZFdTZfQgxgvrclWHNMNKMNSAfCtsDmYQ1yGDAk4hiqyZLbpK+TYWGjNnZ4+WL34W+L
	dsEh15CHRylLA7xxu5+LGCgJtoMNOMcWkHrNuWmaBX2fKTocL6Jp9sS0s3xXnlaN3SPjHmkHVLH
	G29mr0oKaqdvVr8M6up36qMQQMNF4n2Q3Fl78Hn8b3nwYl5v33jIMiMypdmqz+wUFRLIx22y1Vj
	sgf6sZ1r81zWDFEseJONJdL3F5aU4yo/IYWa+AsuB2lTOgd5EyzWQ48AS7M9q2f3wf/EPqpjCEJ
	rTSlnSHaNvuZAlfD9kPcpsbhR+me9VFUvYtuI1VKCkgZpz7QHh6CieDekcBfsNYfTEQylocVttR
	m/rjYPGed33r91T1wdb5/3S8qjaVKSR7ULyOuskRYRpkGVOY0Wy153Dv5hSVmlwPR5gpOZFtZ89
	dr3F+IGXArNHd/6FztKrXTUmZNdKtBkddMExtMMkjxZCfqTvHc19K4IRCdVbjP1W7o/CQUAreu1
	xujxVW5o53UCgWLlCTV6kGxFb2HhY8XWjdYhEisuXzAwOcbp1HUH7Fc+lt+MuCtX4cjh1ZytbEJ
	Xra0PhepuOqvLTfJs12Jq3TL8F8yZq06+INOODw/cRACp/rKrX4lprjan/90hkeLEcJOrpCF3Cz
	vbXwAMRwaaUp5VY2yJKDBElgXc0lrYAKYKR3/woxduCY=
X-Received: by 2002:a05:6000:40ca:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4e4e723dd57mr5176776f8f.26.1797109874760;
        Sat, 12 Dec 2026 13:11:14 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61c362fbesm636117f8f.49.2026.12.12.13.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:11:14 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Josh Pozzolo <sweatshopking@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2] usb: typec: mux: ps883x: Clear the connection status after power-up
Date: Sat, 12 Dec 2026 21:10:59 +0000
Message-ID: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Since the retimer is powered off while nothing is connected, it gets its
final configuration right after power-up. On a Surface Pro 11, a USB 3
device plugged in with the reversed orientation is then not detected at
all. The normal orientation works.

Write a disconnected state and wait 10 ms before the real configuration.

sweatshopking reported the problem on the same machine and proposed a
similar fix.

Written with the help of an AI coding assistant (Claude).

Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Applies on top of Jens' "usb: typec: mux: ps883x: add VDDIO
    stabilizing delay on power-up". The tests below already had his delay:
    it does not fix the reversed case on its own.
    
    Changes in v2:
    - Rebased on top of Jens' patch.
    - Put the retimer back in reset if clearing fails (sashiko).
    - Added Jens' Tested-by.
    - v1: https://lore.kernel.org/all/20261212091405.4182165-1-ramonjesusmiranda@gmail.com/
    
    Tested on a Surface Pro 11 (X1E80100), 7.3.8 based kernel, USB 3 SSD
    at 10 Gbps, with the delay as a module parameter:
    - reversed, port 1: 0/3 without the change; 5/5 with 100 ms, 1/1 with
      10 ms, 1/1 with 1 ms
    - reversed, port 0: 0/1 without, 1/1 with
    - normal orientation: works with and without

 drivers/usb/typec/mux/ps883x.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 9c0a78e19546..988c7a6b259e 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -190,6 +190,7 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 			    int cfg1, int cfg2, bool reset)
 {
 	struct device *dev = &retimer->client->dev;
+	unsigned int reg;
 	int ret;
 
 	if (reset) {
@@ -204,6 +205,22 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 		ps883x_release_reset(retimer);
 
 		retimer->in_reset = false;
+
+		/*
+		 * Start from a disconnected state. Without it, a USB 3
+		 * device plugged in with the reversed orientation is not
+		 * detected.
+		 */
+		for (reg = REG_USB_PORT_CONN_STATUS_0; reg <= REG_USB_PORT_CONN_STATUS_2; reg++) {
+			ret = regmap_write(retimer->regmap, reg, 0);
+			if (ret) {
+				dev_err(dev, "failed to clear conn_status_%u: %d\n", reg, ret);
+				ps883x_reset(retimer);
+				return ret;
+			}
+		}
+
+		fsleep(10000);
 	}
 
 	ret = regmap_write(retimer->regmap, REG_USB_PORT_CONN_STATUS_0, cfg0);
-- 
2.43.0

