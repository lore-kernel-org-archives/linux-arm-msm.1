Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139052;
	b=4SEYUQ4gdJ9wuVqW/tS8WCJ+fu6e//05Gi0nlu7ygevH/nqBona1a/RQEmvlN4GZlz9n
	 BP243a7qJAKMfnUO5maZzKKXYxDV5qwY5U9IVbNSsle9cXC7g8YSs0XfsfIz6ud+yixcL
	 SBJVWDLOvVrzufABpPS0jqSd/t9S1Ygb8/QbOZbZ7nwz3N//tKG00+JmVdkfjM2j4h2Rh
	 Lyc4TNBjmbKztOqOP6nKS+Nj9uV6V9ahkSko5LTIN9G+VNFHIkmugVF0CZqbLvwhTHN9U
	 uZT2jXjtjBOOOBjnx0qySz6+WsjkfAdN1dOqn8H7/DUCr4Hj9FG8qXOcHkokF7sQ4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RCCp1wZh9qYE3yeJyxNchNlt3nuuIekR7ipUEDVq6bc=;
	b=j01XmrZZZS/HQrEOqc9zWkgGS3oe+RODhjVZSQddcB1r/ZJTN/pviqd+WV8IT22vk/4d
	 f9CaeE3wjA+f+/s7P8KHnDFdWIsfBnxiZ+lm57VKZAyLxsr/6fnlCVS6Tidh2PYH3xzlB
	 b+L6vbgrjEFrxGrVVg7ExZlPuL5fLKIqVSb9pTBgivFewCFNsY6dE+tM/g4p3voRB7WnD
	 AeYuGMcKS8t/O0sGkiXihGTECASoCEDPzn754BHbPMfl9d/TorOcNtCbECi5cktfnFCyJ
	 flyHd75viPmYGQYHQG79+kpAT9jMhab0iEHDaNhSZH8HADSgXgrBrUdVre2wz4D54pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg5JOk7t;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A59606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 19:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A59606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cg5JOk7t
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so1305690c88.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139051; x=1798743851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RCCp1wZh9qYE3yeJyxNchNlt3nuuIekR7ipUEDVq6bc=;
        b=Cg5JOk7tqLZXhhDSaVSkmbGyO+yxXFD1d6wy8BE5TSfgxK0B4cXYmbSsBIS6xWdbMH
         G2yhUn9AEbwodkOXKAjZQft7Rc5SoJ5AdL3gYVvBYmXMbDpRn28T2tSLpmOMO7RMHtkk
         Qc57IwFNJt3EZrsz8p7yS/ICHstykBIWzVdXydMmPNMlYmn3L2pK8YJ0UNoMLudaWw+6
         7ckKvc0oPwrq5lv0dqQZTqAcioUay03MJzNeVDnHd3XzD4hJSfeaYfq4cllVgcAXloro
         7r9kzJY4fTLxR1Vkg47FcOEGtiIrhAGtHQv6JMJ33kfM4ZCWFLzPezjrRAdgVzsgXfAK
         0sXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139051; x=1798743851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RCCp1wZh9qYE3yeJyxNchNlt3nuuIekR7ipUEDVq6bc=;
        b=oj9jRPD2ZxksSxcuJRKGCSwBGgiKaS/XESH5ss67Oc/2l9O4BJzR7AAVQIQN08FgfE
         CiplAEeDE0GLJLm001W1+fhNgSBnRssU+AWX1wLoAhFzIJZbYYFpn83+58o1OqgbmV55
         2GQ3E66eB2ze0FzUfcqKGYMZzyAMsLZkI2UK4OAroN9WoG5+ZJTOqWdD1I3Q7AcrqzQ1
         zFQMVqRWxuHg/azuVY8WCH+eEzKotR7goBOWRXcPjBhm9/B7G1cORONEwwLMV0klobBb
         6ZF0NW1HyGpfFKDM1gK9UGvD689zYKAe3BT4dP/5ZaBaDsGiKoWSPE2VFTIEyy7JUcPa
         8RSQ==
X-Forwarded-Encrypted: i=1; AL+hErFn71spf9J9g989JKVJCFODbnH11zcaf0D0ZPif1gBZ7V8bYRHJNjhf1Y/ACDYKNlZT1wFMkiSlmsrDbbGB@vger.kernel.org
X-Gm-Message-State: AB4q+uFXU5C4/0obzYtxs8JUzbqwf79/YZh/2Hd2azpszaVrutcjQ8Vs
	WabTjnkPvyYaoZo7wLNeuCD0+heU6SP5tNkbHoXlsH4I4WWdzjVSx7yL
X-Gm-Gg: AZFdTZfdHt4cjTHR+U7ucuIgoe9Bwz2Bxp+Un655DYic7OGYYTOrgL0/r0cuXP3ngsi
	gnC6spJYwn8OUkof6fwvPKZOEV8RfvijrXKBw97ZE1QP+RnKNaOGUG4NOcZ2+c2v/l1BE9x2aJn
	A5ipSHF/che334QtAW/3lU5xMqpspOTXoPkYIqF4mWII0GzSQQjSInSDeR69NsZNs/Gb9pdSjYh
	OwITbZ/0ONbCuEHnVjo7YVEZhX8YLHlimh3rLAvYsWRrMWW6gzblNgQgM8LrI7xEcu+FhUIUiUu
	am6nyrvtHnqryUM2iBtRKU+VmLGbtSRAFz1Vb7N/d1lYRWlRwhbp4EqG8nJi7EY8UcR48/tvT7b
	t6f+zaZrUpdNs2MovaV/XlaF4NHoWEvwer+Q9YQaFjZQQ6hmCKcHZBAKOHw0dBDJnSxP/6TWwLY
	AhmBJ3vO8lqxVcTT73f9E27D1YNn2HDNfcSlzTn8aORJdBuN0klItcUrOFBQvHVtozjQI15UrMg
	4hE4EA1dYRgyE6Zq1mtoxl993KfNCTJTj9rU7iPidudQumP6/uHash909pp1/fNPFQ2j9YEwp3p
	f4iArVXPDO05Ks3Tw2zWgnsNHIl42aZFLp+xwBsGL64U7QSe3AscKNpy32yA33XyWnrwPxWA
X-Received: by 2002:a05:7300:7256:b0:38a:44df:5d19 with SMTP id 5a478bee46e88-38b277eaaa9mr11540716eec.19.1798139050924;
        Thu, 24 Dec 2026 11:04:10 -0800 (PST)
Received: from kablaze-pc.localdomain ([223.233.81.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm55369228eec.19.2026.12.24.11.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:04:10 -0800 (PST)
From: Bhushan B <sinofsovereignty@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bhushan B <sinofsovereignty@gmail.com>
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Document OnePlus Nord CE 5G (ebba)
Date: Thu, 24 Dec 2026 19:03:35 +0000
Message-ID: <20261224190336.1439-2-sinofsovereignty@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224190336.1439-1-sinofsovereignty@gmail.com>
References: <20261224190336.1439-1-sinofsovereignty@gmail.com>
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

Add compatible entry for the OnePlus Nord CE 5G (ebba), based on the
Qualcomm Snapdragon 750G (SM7225) SoC.

Tool-assisted-content disclosure (per generated-content.rst):
- Drafted with assistance from an AI coding assistant during an
  interactive bring-up session on the device.
- Validated locally with dt_binding_check and checkpatch.pl --strict.

Signed-off-by: Bhushan B <sinofsovereignty@gmail.com>

---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..44242f6e1 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1160,6 +1160,7 @@ properties:
       - items:
           - enum:
               - fairphone,fp4
+              - oneplus,ebba
               - samsung,gts7xllite
           - const: qcom,sm7225
 
-- 
2.53.0

