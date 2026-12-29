Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572206;
	b=SGvnpwgNWoG5T1rdjxYI6Hfco75X334WrXrJsBpzjwbK4sJG9ySyqakTTFDa7Dyy9H5u
	 AyX5dtWgCLCMfizqkpyIawhlt1iRJpU8VlOLmQ0P0AMaJPB8YCdidlvIPq8JGNIsqWBWr
	 tGSj9lXuq4ipMK84yNNtyub7LvSYvBVtbqrurJ5qTETYK1tV14BGLUyaa5mpu/AcgTSLO
	 phP+mnFSBnvkT6/FGA/VvwQaVS62qt0ZUY0lr3QajWlfVc8S9kzPupvyni0VxMyJ8Ar5q
	 /JYYcZnSvjiVE0hIPzo+JiuZcbt0sLJwdgUyhsz1+/BAynFIOanXVzR+DAGqqE/7SqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
	b=XaI/ImiBZ/3FDY7TTmnvEQVAV5WOu2k0yhsD5K/aqhxSXE6pwdF4HtmAa4j7iZKyfNo/
	 hrC84ZeWO81iWAqzxrdprWHQPYaICw5kzD6uHm99/Ij4Cu08XV8WqqkRISOk0AalbmFY1
	 5fLTF9mh6da4tBHIbGS+HGdGBfBKiDEupBbkJ6oJgQHYHJHxvQ/rsZVVKOL0+qk9Dmm8l
	 kKR9RMwYf20dWH6n5JFy8K5EQ5vPIagDGWOvU1axcewOYttIzmdwwShPaqJpgXAXLyLgE
	 3e3zLBICt1S7kj0e7m7/6vaJTbff5ZqAYFtqIdhtAD5afbXUtqFNvaZCWqwRNMtZdbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSMzq3ZS;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E9F606A6A9
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 19:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E9F606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kSMzq3ZS
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-585e6c7357fso2641393b6e.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572205; x=1799177005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
        b=kSMzq3ZSIxAL0nGQI1cWEGlkiW4iqUTS+1zgV/wVGciPc0etrcuds3L19+lRO908qt
         Tv+Aoy3F9e3C2/IRab9HtEIvqBdB9SJOYeuFdwTH+xQlb9MkQ2WDhLOhrXpjSnGT1g1B
         SBcG5EpDCts2M7nvEYS2T77D4y2ccz95urhQVZm22oCPKgtEishR8lyW/mD0xQCXYEjl
         EyVIiEBHad074P+6WYfSyLvdNeCyz3tgLjAk4S8rwnhK0Niog7iGdueitOeA5o5q7y3w
         t0lgbB8ZC+8hoaQ/LMhZd61Woq2d0AmfAeYArRBDcGfW/2fasuCIxh1UwFnUenFCwND4
         Pvtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572205; x=1799177005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CbV2M53CVuZf2MVHAUINNCnXALaRr9exW6QzF1UG2rE=;
        b=MaV0zKXk63bKhSrqHo82TCle5nbZwI2gFCbtLou1oHyJLMnQOFhr0jcOPo3inDbhpP
         4qAH7k7ss8MaWqRUhQVkGrUPuSarI0zJZ66mS0axZqN5yy3TZu7jv9dc1gI/olQlXZQJ
         hks8JAHCj8nO3ekzKkVOrci1VhzOqUDqkPzxzLiMH0CI8NTNCfP+RN5DtNmQzPnldC2c
         1PE7NV2BofHM9mAqdG3FVxJ5K5gDrbc0JJGcagrY+iau7MWuMQbE6gRiNeOBGdVNXyNa
         kgB2ZxhumJmZn4UyFbGfOtz2otI0RUyYGE2yA/6XVGdkQAHRBOS6LoeI+8y5oEs6nU+z
         BReg==
X-Gm-Message-State: AB4q+uEMBk8BAH2uuhxSjmn4w2YGYV6GRq6emGX2XEI98O+Y7G6grn6z
	EIQhROFgi1F9/2bmBJNjFvzVQ1CTSZNkEOiDWBtCImlndj7Wskc1u/Qu
X-Gm-Gg: AZFdTZfdnR5X/prl01tiYaT5pVebtEtI/0XRMawuVvJZStQ4CFkGiNo9qpj4T8Ib+QX
	4mmVfRccEKE/sCe/T0HC9Dzzon+fCx/+ZqBlznj5NvCMG0AaM07hj3mpHTW/3ldimRMryVZG4P9
	IW1zHXFi2NxPb4M8lsrqzlZ2m7OETR8DGVgYJJWWvmJ5LE1yzZ3bwUYsSNtQ+BVuIv/ghusR8+5
	akLn/cTBhEk6FP/NGOMwLfJNBIt7v+C75Ys6H9pUCwqjXq9evWFww/HakC8RugPhXmB4v6n7CPq
	CLuxq57VldJv5Lm7QtxCBWl1oun0g3I1EANlpjKe4L6fB3xUfV5obAU0Auv+emxOIpQDmOHSwnz
	qOta6oJvlfPOwuWMJhRVXx5P4FDm8/JIQLG5zR/JnE5wNHE34fU2+ixMPwDwcvG8R3O37JJbj0H
	9hnxHIdC2UszvDylakos0i83XpXhdPNIrrvrZRDE8+K9T1Z44IF/j8gP7RpiEo8K2U3r8BnuH+H
	PB16LQWUl/GNNTnHtdIY40B/iPqdK8hzIYyZqPA6bEGnCHfMIalP6wLYHhMdrFz4yiSYCjN9/ba
	eqipOpTHmj5ULNR2o8nKDj0u05rqD2nfGkn0BdKzoKhTO5P0+d2b9GbMA70XJBSttxSp3u2+VX1
	68PyulXVuQ0LzfXFvMyDnMbqS8hHhdC1gW+5998kF
X-Received: by 2002:a05:6808:4f5f:b0:588:2177:92a8 with SMTP id 5614622812f47-5899dec1088mr19377698b6e.37.1798572204980;
        Tue, 29 Dec 2026 11:23:24 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:24 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>
Subject: [PATCH 1/2] media: dt-bindings: qcom,sc8280xp-camss: Allow required-opps
Date: Tue, 29 Dec 2026 19:23:19 +0000
Message-ID: <20261229192320.30-2-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229192320.30-1-jreilly1821@gmail.com>
References: <20261229192320.30-1-jreilly1821@gmail.com>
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

The CAMSS power domains need a minimum performance level to be usable.
Allow required-opps, with one entry for each of the five power domains,
so that the level can be described.

This patch was written with an AI assistant (OpenCode with Claude Sonnet
5.6).

Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
 .../devicetree/bindings/media/qcom,sc8280xp-camss.yaml         | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
index 354130aba9fc..b52878ac9773 100644
--- a/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sc8280xp-camss.yaml
@@ -117,6 +117,9 @@ properties:
       - const: ife3
       - const: top
 
+  required-opps:
+    maxItems: 5
+
   ports:
     $ref: /schemas/graph.yaml#/properties/ports
 
-- 
2.56.0

