Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797424238;
	b=mPym5Y6qp4MlWO58m80mB/TQnDz+w3K970nzKZEnHsYR+jfvuwwcNv/PBKiB+muGJpnB
	 iUeqwvzcJpkApn0eOEbS9EK8XsCYd6A0UxzUPA0AaaBT7KeCIgODJlMoDOpNITKDz01ua
	 YgQOIIozc7n2gcnoS9AUh7eSDCG60XXlM6z4EfjBq09eGRdzvfMqLbhXFupqC+fNrX9bN
	 hjDL/ymTuQs1dGCIhMN+9OaduSrZmkWziuP7ae2KS9PZlRnY2q12qUVmeUGaiHACz2H2R
	 rGuXk5Rezv+k2AyFg85zgDREU5wf9+sr3eOQqdqvU6ru//M59LRwP8z0OsY9nWGOnJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=YuAh2zZbE1wtsLmWayjrmYPF6EkZbJMvhLJX61MhddY=;
	b=CdxfJAe3XW5DqQ1MP+jd6sU1xUFurtlNkY96yLYGMC0wyOcrEat7FT2UZJhLkyaDZvIc
	 a07fgKY546ALZjx01Vyp7Kxw9XJAju/oDSjIgnqzVnnaP+lajQfljk+SCeAobjDWfF8TB
	 HOV1gOsMiwnGTmNmxwtfZO0jVkXEeNSK2fAIN/KusV1G3fc8LQssKwolq4MC3usVyIYsR
	 Odokz488k9kMLmsObddQZ3v6b/2s1mo5AXt6Koeqh45ejQi0c5pvJUfcORKy4xd08ILHQ
	 3F1sKqWtk49nMpxwTgF/vQL8PTFtnVdtaqTlgBSZKTN/x051YRGhzZ2DzvlWaRhmZTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NW80rsRY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEB0606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FEB0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NW80rsRY
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680b2ca9f8dso99844d50.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:30:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797424237; cv=none;
        d=google.com; s=arc-20260327;
        b=XHTczfzeDLc9rercngbf3ylYSOji/MPLvxBJCqj7xg2yklvpFTf9PakwrKoD7nEgtH
         pv9LKoqIr/H3NU/W/V5+PqSUy264CnMDdD4P+zD/ZLyJ8+4cG77+vNtZgNscnanSExfs
         tmqIsPN5lWcYiHdZ208OXh7uk7u6tBkMEyislAclxCk9O8tOkfEiJhzhIWjcne6nzUiJ
         VDuYm2sqKj1kYup+uq3hOsAUt5aDBEJwA408AjlnVYdVsQg3brtidWRIo4wgYZkDZUk6
         KCZ4Gh8/A3p3DSKhDU0T1F1W4pOOJOgfJfXJH0HUkkPYtnDv5tCyBvZZtveZzInVHkmF
         WypQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YuAh2zZbE1wtsLmWayjrmYPF6EkZbJMvhLJX61MhddY=;
        fh=qoy60WdVnfavWOy9+TS15n0JQ9KWpl5xUI1QLSVvixE=;
        b=XA6YFgmiD3j6epsoP5UuaPYtLG1XhTs2DrwlMAtpXvYel8pFoNYWIU09c0EV6RAxm8
         96bF1wGDc7pBbQo4HA6qTnGzQkkRxaAQenxxi/wqU1JqIU73jNUYSUHSc5RO6yKZnahT
         /U6RuG0/ZqZ/8TOTxzoenD1C9QpOHTB7PjhwzI8yIr9Yhy5KiGOUMDLN+FzmDgQVyAG0
         DW3VmVtviAE4iR9un5l0JSxXVUTDVgWgaUC8ZxqS5Ar06Z/uZpJusUlXg66ccVIQ4trr
         fBHfDO2ISAKbP8YmQI9Yr4R0E9W+lu3KMGAg9fB1F5pFaDM/CC4VRJjI//nqmlpJzjgt
         myWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424237; x=1798029037; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YuAh2zZbE1wtsLmWayjrmYPF6EkZbJMvhLJX61MhddY=;
        b=NW80rsRYToC8aMebevGi+EcI/4gWeGMdy2M3GjlaTY4hezXOUkbq1QVTclvJ+RSwcK
         Ec5RWtGcnAweI+lsS+Rsl1If54xjpreOHDVeOSB93XlbbsQmN1Oz3dqu07rMdJmS1yH5
         zx6WhcSTOdZhqauz+PHt81j8pI28kWMM7giOIXyEjALMGc+upTh0oYAq6lM91pneca8P
         7smN8Nr6KY1pP3K8pp9PZaDAHetrkj09+/1t8125iL33yUNazmHXQu30bpjoqEHjKikR
         SfphszUbNN5kmP3aQW9Fj0CF0CZQYz7y1tGexXl+eY0S7KA0slx7eb9I/TBuUAidACKP
         2VYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424237; x=1798029037;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YuAh2zZbE1wtsLmWayjrmYPF6EkZbJMvhLJX61MhddY=;
        b=T6BGBQLw/pMpT9QfXHNhfw/OLjNXpdbs0ZWv8QKhsRrzG3giAaoH9sQWQPhsX0sY41
         9iG56ML6QiTiwPeN2df366a0BAmernpMLnsctwItyAO+lVhYM+w9aA3TkVJ6nElUdYvK
         UdQDejEOv1j51slqMN5xfxo9MzteMnGH4jroygTi0jqqVEz+boLV+kjpv77kq3DfwI1Q
         L86gfj1eHAquZtLZ5VhXoWC9vL5MQ9FWT1WT2cK5/U73R0n+nYrOqiLEzxQBgaEVyLLu
         SJZCvPxjXMIK5Ei52W6sniVHbEPGAioyEHpQNCABIQt0kwDHUf5WKXXji6ziYuNm1RW0
         d8uA==
X-Forwarded-Encrypted: i=1; AL+hErHiimWDJREndkqTFXhIF6LIZNtfRqGE6/Xxluz72mxZg+V3YG+DjHrw06uNBDofu4OPwJcTE8USpOvJvyyz@vger.kernel.org
X-Gm-Message-State: AB4q+uE4P7vWi58wPUmprYfDugn6qP7zRDLHjDZx5vo9UAYfSDePZCfV
	E4/oR+ELrCVHo0IFnddIUux2+A50GfPYEhDI3ArBI8LGNfPzqQbOuJg54jCbYas5yzcIzeDLfsq
	uJJzjO0a7qwNQL8JWgM4NSj6ufBxH5kU=
X-Gm-Gg: AZFdTZdqxAxyrkiPoKDpu21j/+6uYmaB4G5gPjIuUSIPNFfCkT5obrww4OU3mTlDJS8
	dWv18Gw73K1N8TdHRXM2Lieei2LoB2C7HahP79Gi9PN7HxSqPntK6ftRY5MU0YJRsN0fAYCTis6
	ODKiQ1JWSZL048lXDAzs4FN4E32ys0Bi07hHvcSa2ww4cQx5iSpZCt0TjykPOB31bCPnJ6wzJ0X
	PlbecaaGwWsJiCVnq81C2CjZW0QIdKv4HgyFRTJdfI/IPf+zcLuRVV9uYNzPWj3QYplf3KddW7O
	s5zG7ie4xZoGprAJiSZjI8S7N2d8Aui3MHHnLifQBvgPop/3kyrWPQoXNMMXGUuvOsVnEMyqPas
	1esNLLCUlf0Wjqt/czktCcGBRZ+0VBI93GSzdumbh9WCFg2aBi4OqlFD7hafRIeMBuW7Qufv2U1
	uFSK+iaNgjreEq
X-Received: by 2002:a05:690e:128c:b0:67e:dd17:2d3e with SMTP id
 956f58d0204a3-680a5a5bbc9mr680833d50.46.1797424236783; Wed, 16 Dec 2026
 04:30:36 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Gabriel Almada <gabriel.lmd@gmail.com>
Date: Wed, 16 Dec 2026 09:30:25 -0300
X-Gm-Features: Aa3M54rKaCeHBkYVCILqOx1_WkcgBOCYtlGG8F75gWK5Ns6aUYN8KF73ZHkK0lM
Message-ID: <CAOusNrNLQxxgqWK96_ckiu0VYmAogPWtVo9cYQZqvLT6an=zkQ@mail.gmail.com>
Subject: Backport request for 7.3.y: irqchip/qcom-pdc: Add purwa compatible
 for PDC secondary mode
To: stable@vger.kernel.org
Cc: maulik.shah@oss.qualcomm.com, tglx@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I would like to ask whether this commit could be considered for 7.3.y:

086eac130a94 ("irqchip/qcom-pdc: Add purwa compatible for PDC secondary mode")

It is the driver half of Maulik Shah's series "purwa: Drop the Hamoa
PDC workaround from purwa". The devicetree half of that series went
into 7.3.6 because it carries a Fixes tag:

13ca1c0b7d8a ("arm64: dts: qcom: purwa: Drop the Hamoa workaround for PDC")

With only that half applied, purwa.dtsi declares "qcom,x1p42100-pdc",
but qcom-pdc.c in 7.3.y only switches the PDC to pass through mode
when the compatible is "qcom,x1e80100-pdc". On X1P42100 the PDC stays
in the secondary mode that the Windows firmware sets, and level
interrupts routed through it never clear.

I see this on a Lenovo IdeaPad Slim 3 15Q8X10 (83N3, X1-26-100) with
7.3.8. The three hid-over-i2c interrupts (TLMM 19, 51 and 67 for
touchpad, touchscreen and keyboard) fire about 480 times per second
each. The touchpad is erratic, the log fills with "i2c_hid_get_input:
incomplete report" and suspend is aborted by those interrupts. Before
7.3.6 purwa.dtsi used the X1E80100 compatible, so the driver did run
that code.

With 086eac130a94 applied on top of 7.3.8 the three counters stay at 1
after boot and do not increase. I checked that over 11 boots and have
used that kernel daily since 10 December. The commit applies cleanly
to 7.3.8 and 7.3.9.

One more thing I noticed but did not test. The same devicetree commit
was also taken for 6.18.65, and the PDC driver in 6.18.y does not have
the pass through code at all, so I cannot tell what the right fix is
there.

I can test a queued patch or provide more data if that helps. If this
is not the right place for the request, please let me know.

Thanks for your time, Gabriel Almada
