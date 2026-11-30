Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062767;
	b=MWWzIJWy1NR08FH+rhQ3234NTzmcESYu4f+NFp373Ddrg3zYGmTpp2X6chArFAT7gYZ6
	 176+tdF1bfvQsgIJEO1l1M4VLG5RF/Nf2ssEJidhZM8nnQVvnodFxjrTXIBi13gNLrEM1
	 C29GGRyM9T++Lm/y/F78XFPvWVyuxAg8HXZko/5T+iBvSRdBJOe6/RDd7f6GbVvEK8UIH
	 6RQYnlX/NIa+Aqh/UicJC6QM7VlaMhTwLHsY5mU3LHpvIAQIeHTcseZhprb87G4otRUut
	 inFEKBZl1o1OZz4I/mdVfYRxS06A796r6E8fspBjFagFoy8365yBHpWeAFzDJnxMw1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VycSKEGXaQhsdVOHsAnJCL4O9AH5dHceowRcj8d71+Y=;
	b=A91Ur0hOTV8cZ4QfLYNFwTl+0rF05TFGKPdH3BMWa76neJ55MGCXFymTkjMxjIQ7cu9f
	 zdRWR1WiYsNqbDJ0XPq0CuL8LbHodWvDYg1PvjNH0+XYeNwEpz3ly6dkKVmA8mwcBC3Y1
	 jcMxNrvhx1CNFGCn7UgF98aj7C4iJWkDT8Gt2IKxw6jKjqYGqXkemEd4J3Cj/OUuHCCw1
	 HEvojUVq7xD3vrre4JXDOt1tLEQe3IKNooQgTJSydqlBW6NZatxEPPXhTqXRUrzdAJBZT
	 1oA4tFOeUo66RRuTL7MR1phh+5sWuavd793v5mLE5N0UdUbkJNqJ45B/M1OEpYOEIYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gODPjQda;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C691606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C691606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gODPjQda
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id A89B03F528
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062764;
	bh=VycSKEGXaQhsdVOHsAnJCL4O9AH5dHceowRcj8d71+Y=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc;
	b=gODPjQdaI5vnTaM6fFWF1DdOy7VcwVNzF2PJt9ggTgA2l4Jf6fxmm/4Io32h8p+DQ
	 Uap1j4J3vQByVczTtgqwThILN+LACq7O/X0BR8wTEr31ZghG3pW4wkDRa4iKpmSSQm
	 X4UZS2Aw6y4Q3twNdQLJcBpFP2TiLrRFdi53sS+N1zsFVwydwINlKKc2kOZz+/zhqS
	 mO0j6wR+eeSUxah+nhe3sT9IMAFbidwLV+hBB07sb0J2fG6fmp4rNZVzJevyQsaeIK
	 2paEAzT3xIUEIIT8xeUED8ijIfvGE80IT3quVeXhjl+hfERsjJ8r/gp/+qsPaDc1dw
	 ddUv0rd61jHvoieCkEA6z81yhO8ANeQaBqie6OS4/+yzveT92Wa23TzpWHTxjhtG3k
	 hq3VruuEg+MDcnUw3ortlS4BvctOTIjz+BXZZmjLmZSeHe3whz03K34u8GmrjLi2bG
	 0lJmi+zg0jEp62u6T8XAh+lCnPIdKsenJgMUy0sNasGVpTmPu6cM4zBHDDDX2jLljs
	 L+3cDXbeuCqK9shtrRwEWpz7JiryUzhT1oY2VUwtqOPoHHonMx6r9c4xrm4D1BEvCN
	 OPKK8dAFKlzWEQrqbjvViLwgpk9se5lWLm06CYsSAs9K957OTcTsPhYMwHJJb4bqn8
	 5rl35jSKPnMUYlI+VtYgJw9w=
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a589b28bddso2272371f8f.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:19:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062764; x=1796667564;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VycSKEGXaQhsdVOHsAnJCL4O9AH5dHceowRcj8d71+Y=;
        b=X3SEseHY9D9FLgcIiK3WY+46jDmIRfWd3qGtAm9vic2oZ0M/f4BLEj9hY1QdZtkiHO
         7B0VLdmPwOV4mRxeXiK6kaZKybrUDf8pbs5Tb1ZrJbA+EI8xeIYRWY8RDylRZPOgiLD4
         NPqlr/hIScPxTrwbs5eUpsgCdxUmxkgh+e7QtmA45zfG6l92OiCTm1NxNP/REU2+sG4f
         xyvZ4Ji3POZ4Ye2PUfyLe0O94C2pYxiKNVf0QnywDf2+wTbc4UUjRr475piEdLNO0Be0
         x3bT+tMGzfeYLmPzUyhCxl/xnlcx3AvwWwpxPJg0ZYmiYE4/E6xaJDrOVbmhxC91vsMc
         uuDQ==
X-Gm-Message-State: APuU4Z83n7EkSed2ZU+NDAmoBNpeoBFntbHdsZqrh89LEflPL15B7UBu
	8YyrfnyxYQ/nCxApmNm90U6dOPovzlad4sHwWLUR8u4LY1pfiJ8S2po0j7j4a++ik/fGR+lIPMU
	s/3y+ktv2+FSVCFomY7Wof7I7+PQwmgKEmq63jfTameJFt48HTAI5HyRaGkctFVIktmzBS7m/PR
	s5hodIwQ8mZVhGWohZbA==
X-Gm-Gg: AZFdTZcUKqY1iBBhp+27yV7yvxNadqmnWlf/1SYXRkYT0nB00saHSUMNqcxxKovp3I8
	RXRONa8ECOMbFKCAGpVJzd3JVXvQ58XZMWlVQzcrkpk1gbL1/g8VuKzV5SurR4GrRryghVLeabu
	NfjCLaRmVQ6LLFfoJznnsbWUjdLXB7MN3AUd/Bbi/VjIHwR/xORgyPRZgtAhRmweD7KhWL7wh87
	rsQwVqiMgfSTni/hZpHzoaepcjLtAe2cAZLzfriXhfyc2Rn9ivN1tl4XO7cBhdHLVonK51tdC8m
	MIw2u2XxVNxtdFjTgwmSB5zXSK+xJxGVcySvGJxOuLjivLryr+121O1v1IxU2N6DTqzuA1vz2WM
	vWUNRImLdIjTCJgc59OEKpwhkW/SZusDG5hQWI5VqHJRjVFLS+CmWDfvRDPQuGq3SDSu3yNCIRo
	i1WYd7+wb1OCtPzVgI8KFXMW4D
X-Received: by 2002:a05:6000:4b1e:b0:48a:f59f:8b70 with SMTP id ffacd0b85a97d-4abb4c7acf9mr63103626f8f.46.1796062764245;
        Mon, 30 Nov 2026 10:19:24 -0800 (PST)
X-Received: by 2002:a05:6000:4b1e:b0:48a:f59f:8b70 with SMTP id ffacd0b85a97d-4abb4c7acf9mr63103589f8f.46.1796062763855;
        Mon, 30 Nov 2026 10:19:23 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:23 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Subject: [PATCH 0/5] arm64: dts: qcom: support HP EliteBook X G2q SoC and
 panel variants
Date: Mon, 30 Nov 2026 19:19:09 +0100
Message-Id: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBCE4Vche3aTbgWNvorxIGWUVUObLhISw
 rtb8TbfYf6FDFlhdK4WypjUNA4Fsqso9LfhAdaumLzzB5G94z4x3jqijfHFlspk8a6R2iH444n
 KMWXcdd6il+vf9mmfCOOvROv6BZQM4ix2AAAA
X-Change-ID: 20261130-hp-elitebook-split-1205140ec279
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2260;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=NymPQEyySX+jN9q+FZUVRpaA3td7Uh56y7SpNC6H8as=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4lgMhkK06k68E19Oc0zz6XMgBg2IM6oDypZ
 VsCsZ4qpLCJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+JQAKCRATSY8DLM/p
 2jODD/9q+iAVFGjvkB728Ct/vLhH4gloBbtn2U+EqQskgtML/RvkxbGX+eqFmeGyQM6kIddpq49
 kJ+J3m9cBSNSJMsT/HRcyGgGu9LlgU5hTzfz0ZMxm+9qf59EGF9a+kH6yzWhuZRRSTQ5z4u6UEC
 10fK5ma+yXTdOYRDdJJ/CFFmaBxUcgfleeyC9ya73242HWNZk+i9DN7PGosNIx2lD2tV/yFHEId
 I+CK3mOaj7F1HHAsIihUQtVPH0gp4LdABz4UVkObFauVaeGmC95ceGusgzN5FD6ljCCtxRI1GIM
 wBjv/sOyfF2E/LXs+Vhyp4pe669IPRIXfRQcnjrByqth/kF/jX0PmQyNgx0jvsIlVALqlElXuXy
 sNxdCiZwQgAPU5KxSYuT/CmnApxLZMJGtEOF0Hwg9ZPibRwkpeyQGNNwKLGTUdVOdab3vWysdZP
 5GfCdugtKL8UHSkDNIZKjCPv5zbx5+gBa2+hus4HwtOSM1oS2VWvsyzUW4M8Ydxa/LOSHCvg4lS
 Vfq9S9KtO1kAJAVGUlA0CSCaxwBnLOcrfuMBiGeeuEBPmqBa3BnuXhyQ0lJLsuwGG8osFX7PnOe
 6HDxkXyyKhDxJ+a3VsL8OQAyPqjL2iMmt+mgfkw5niSB8Sl7jWvUswRbkhVU71/sXtVgPAf8cPB
 FD9Ds7vCy3DzMeQ==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

The HP EliteBook X G2q 14 AI is available with Glymur and Kalambo
SoCs each of which ship with either an OLED or an LCD panel.

Move the shared description to a new x2-hp-elitebook-x-g2q.dtsi and
add a Kalambo LCD variant dts which shares most of the layout with
the existing Glymur model, but uses a Kalambo SoC and a 1920x1200
eDP LCD instead of the 2880x1800 Samsung OLED.

I also changed the compatible name of the Glymur device to include
codename and panel type to keep the compatible unique and specific
enough to determine the exact model and renamed the dts files
accordingly. The old compatible was kept as a fallback for existing
consumers such as QSEECOM.

UKIs as produced by systemd-stub and stubble match HWIDs to the
compatible so it would be nice if we can uniquely find a matching
device tree by looking only at the most-specific compatible, but
I am open to alternative ideas or naming schemes.

Both the Glymur and the Kalambo variant come in LCD and OLED
variants so we might eventually also need Glymur LCD and Kalambo OLED
dts to cover all of them. I didn't add those yet since I don't have
harware available to test them.

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
Tobias Heider (5):
      arm64: dts: qcom: Split HP EliteBook X G2q into a common dtsi
      dt-bindings: arm: qcom: rename the HP EliteBook X G2q Glymur compatible
      arm64: dts: qcom: Rename HP EliteBook X G2q Glymur variant to -oled
      dt-bindings: arm: qcom: document the HP EliteBook X G2q Kalambo variant
      arm64: dts: qcom: Add Kalambo LCD variant of the HP EliteBook X G2q 14 AI

 Documentation/devicetree/bindings/arm/qcom.yaml            | 13 ++++++++++++-
 arch/arm64/boot/dts/qcom/Makefile                          |  3 ++-
 .../arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q-oled.dts | 13 +++++++++++++
 .../arm64/boot/dts/qcom/kalambo-hp-elitebook-x-g2q-lcd.dts | 14 ++++++++++++++
 ...r-hp-elitebook-x-g2q.dts => x2-hp-elitebook-x-g2q.dtsi} |  8 +-------
 5 files changed, 42 insertions(+), 9 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-hp-elitebook-split-1205140ec279

Best regards,
--  
Tobias Heider <tobias.heider@canonical.com>

