Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798010483;
	b=2bCFApIIpe6b4jdF69odNuWH8UbADRNsegSmyiy4fzqsIdBa1/hpV2TGY0JFUaVse7mm
	 fqyfiqF97Xs6V2kyN8p7eHwLWT+AghVkTjEvb0BhehgBDXHtN/QN1H9QtVugjDB5qerzH
	 r/bYWMWQV5Wke9fftz9aoSqf8cRY44uQe1LulEYeBiMG8jNuSw/UPjZOtEPR0sx/u3K+R
	 irqopl6riH+v+59lOnoQT4ql+bVtA4H3frDd/+jsSQgxcZ3VkyTgdvwaRiPxBeFR8ZY9C
	 nJAEDlQQsQFxLeIgqm0CdiYWxgEttRmUmoGgYTKmS7j00+we0ZjfsNDTz9AKcE8lscg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
	b=TEx2zJcvyKrM28ez5ket1lgXnYYO1SKlwS1I0bJrJxnwn3j+f0Rne9UyTqP2UJsf0Dev
	 wmUyxwhglsuMi7fUamlonltxPUAok5ecKyue7Qf9s8Mgd1zl+I78ZyeT3FvCGH9uC/lCl
	 +yxPnmNjw7mvAYOdIuxfvuqqq/Y8So6GJjUidYXqvxCsrPqvOfDMCFsHBs3vObW5Clcci
	 065TuJTN7zLYmEA0pxIy4cI1R59c2ic4WDoOoqyxN5pLiLjqYF3YxKEFMcl72kpZpiaw8
	 NNFkFqsJloAPM6QPEQPWxLpL1c9yrhPwVRA965J/krYJsz4kV/R2s5JqiDoi/3eNwFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVzTVCGx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32541606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32541606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVzTVCGx
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d20e63de73so1571172a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 23:21:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798010481; cv=none;
        d=google.com; s=arc-20260327;
        b=eURVZuUJQUcY3LIcZjKW3SNb9QeWrH4pu8m9n+0eLZrsEPFjyXDspRXCkyLIkNDRiL
         1k1bp5DF13V2rXTBmjkJ3OJmECTMJ3EVLShIwJ9qvgyMGFBMUIl/F6p+Btk08k2HUmdc
         DBBEjzUWTDCJJhXhLpVukU4B+fYfWD/OVpXiidc3MSCLfe7SmGhBiAgxa1wu9gaYqD5g
         zKwUZDe4AmhjeIJaiv5MuleONqne36OYy26uxAPvlVl2KlafdrlKgs5Z2oTH7PqhENeC
         VbkHuQlE3Hj3AMnCDc1JtIXN+Nhh/Fo20VqTYYFvK5eeBTnJWKjPdKwqNTn3MBScPvqX
         X3PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        fh=NQ8taPVs5MNHrn/S8ZTOnAg9LlDup1C/m/E2Ui5iokw=;
        b=Dzl38u5JIIQbhtURwPezbXD01ACGQWq2+0go5BeatRJIgCSzdxWtapvGT05OISkeIj
         n61hZKvI+qSYPS52K18cuTyGX1UdF2wm5agCByAxor8Wb601mwWVW+cjYOCGWOEwZTOI
         W8UlmeZGR9o9CiATj3eEJ19VGHLcgBJY82BMfT3kvyNrfeqmcnSxP6+2qQmLtauL3zHn
         phq6vSSykmskMhiauxEc112z6gizjI7WcNM5JkUdLEd4nkUWAKjkFmn93P7rK5wl6vMT
         aFvmakHfWAVu92Lye+3qXI0yrgJQ+euactYy2auH89VLLEVixavmwZfUVjqqiOihZHWN
         DRaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010481; x=1798615281; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=qVzTVCGx5B+Hed6o4S9IklXRZJfML6llTvaQ51Vv987LwJpTMMCT+g06Exg0JpYCFZ
         YZahunxeAfDF1tUD9o0nLxfckz2g26+8GYUvpiPz9HKw80EyqptxjSXOAkmh2S41PpMP
         HlL22XFy/98XkDeZTGKJcPd2zoyMV4inhP4w4nqQntbZ4A25j4jwRtncqUQulzRZRsBe
         nw7HffAcSsAYAS9YQAi9KgCiu4QXM2+3uPC3SxiHGbRrqvQ41wVlhJTjLTRQi42v8TBl
         PdKOSEx0cQJhkUNWXvOG1K6sQyEWRe9KEDJ8bxuzzf6K3D/AGUDwVq+2BTQkdt9bkiIO
         j5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010481; x=1798615281;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z0Mf5vLxZvGi2ja9mpdE4NBX+s55eFRxS/GtW69hzF4=;
        b=WO0ytayrjhtIX5fGsxVkZanfoR+s4GyGW41OSDjTKKtjHZJY0vKoRxsSlH20RSqYUT
         rQKFnwfboCWlBeR3fPt4DnmTz4w2AzAMBK1wJxuXMlkQOv8MiYBegk7tdxFmPHWf69aY
         zQMa+O7+6f0ide+rKcs6WvE7tK7mqfJuNRvbR8lwpKxHQfqhckcv3fIH6G56eiwJdVVl
         CcVhNH8bhILeWSLZsXjzW8wsTmiCPrnKyZ1/qIk4H8nq9mQmhtdaQ7/n2cLpjXXT5wnW
         6urdOSesGNo0M6AS2gxo1lFvNORYmB71AUt3ylKoVUmsugCJ7J7H7dU3qHbHZSlD2aPw
         AadA==
X-Forwarded-Encrypted: i=1; AL+hErExEb1NQeq9aA7UvUxxNieGRmT5hf+zaceTaXZaGbDzc31yTMlrMdbMvYIoIKkZmRMmR7Qi2ShjfxUYdaQf@vger.kernel.org
X-Gm-Message-State: AB4q+uEuob8PSpPf/e99MW0BG5CQz60TAE5w8d3gWue1sVZrRNjdF416
	uYhuyg4ZoMpylP+mcQqlQ9eoNzNudRwoPJr3Mp/owKstlC3o4pMePLDI+8/RTmngpNyw7/7GL5E
	shPpaqMHCnG4D7/ZJLAKrOj0rfAONRw4=
X-Gm-Gg: AZFdTZcUGmMWP4/XSaebuhSnQDFbZEkeFFJY8XmMrCeWelxJze+3IXSMYCrX7rWSPK1
	R+6CKPpaBLnihUswADwUf1EL6XUXNF6C9QPZG9/8JpgRImm9IJuLGYiLLKvpeWbYxQqw/77ODBa
	j/kKFQ9/lUatM/87FZySq0jCbAKfXNBHSkgGEVnsUyn/LfoEZrMQWv+UJjBnuB+UAQNzVuXHLCh
	YMjObqlWM0HVIGrXaExlT2M9GCJb3MXx+bJfdfH9d1zBZO803DDJzDOs94auzWPG/QYBWAeAPqT
	LXxI78DXdKuwDylPohMftmt4uyk80an/ZY5lvIcOjdopPX/RUkO5oHdrDIuhS+LVNpAmW7HQjY6
	5v3GtCnUDzDvrQZ1RwXRCgS78QJsMi/qrUdqSOl62iEl9fmovy8WvN+QEZp7FdSgRInZf8uLrbT
	OuCX1O7Nzqw9eT9YWC1aVvkzpy6oKn2tTEoTwRwMtGhEfnSvjHQcLsVEti61fexe8T9AQqhx8tg
	syh6GAwo0iyXerAhjpcycs1fuwH1InoizQgKxAQqMpyDppB56s2Q3LbMFtnSorYL4Z7vnxP3h3Y
	tzryVA==
X-Received: by 2002:a05:6402:c4d5:20b0:6d2:bbaa:a75e with SMTP id
 4fb4d7f45d1cf-6d2fef259c9mr1936370a12.13.1798010481386; Tue, 22 Dec 2026
 23:21:21 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
In-Reply-To: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
From: Coldboot48 <fpestudios48@gmail.com>
Date: Wed, 23 Dec 2026 08:21:08 +0100
X-Gm-Features: Aa3M54pKsoWZxJH0HzIvMU3WVfECqV-z0zSYjf5y6QfTUDSNl3KIs4P-f-Zt-F4
Message-ID: <CAKtGcbnKB6QhkfOtwdnwqa6=TNjb3X--wDSJZg-Qtg3VpBUOwg@mail.gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c..6e17c48 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - oneplus,salami-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink
-- 
2.56.1
