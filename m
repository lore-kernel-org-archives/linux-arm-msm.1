Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030895;
	b=VUiSuX1ZJ7u8Q88U8aHjl8tWuicHBblAbGxCNhny0BsxZsj8HgfIlMqTjM6NL5VBWoW4
	 873qmeWx/hpXpZYGo9cOUjulbW1k7h18BYcjxbdAplmnPkLXGsTB8Ane4Y8DoS0ZHQVis
	 pj5nZ6+baiU1NOsovmqv6hJmehIbg18/JMatTBcPmPOQSoHlMXQ0Cl3ID/twJTBYG/tpf
	 gD++5TYOTnFNDsXdst34EDb8+7aycI4uv2PXJZxbA/2E8/hIsOFxwf63fj0WsPXqNdJgR
	 Rc8/vZZ2HC45P5nhziIDYhZKwdJqcrS3U+Jweo5yPKKVOq6f11xQW51D1w5Mahltvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
	b=db80NENFN98+21OJlkzZJbVqW3O55pvqpK1Mgl9GagPT1GwnNy4c1jgrBpuGtXFw65un
	 LsfwjxNCnrnwGPKD5acVBYBiumiypDvcobdUW2f8d/mCOVw6twHJGl7Hgjqyq0YqPCAOx
	 SV11Po3yZp7juMwgnvcv/pIH2qmvFZD+TMLPQqN83f21Pf6Z1xY30DbWcYyX+AUWDEJot
	 gIbRVhW/g8e4b9wlrRvMPBJeopISHXMMl/eJbWKcfa4Ve3z8IbvvWBzzH18WyeSiBtN42
	 lRgZAkJmM070AFVmfzetR5NPeucq89bvTJCfWo/uRi/Mjcibr9eK7fvwwbzcmPo/yfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YV5T54pE;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED014606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 13:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED014606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YV5T54pE
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c566b9e2899so297317466b.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798030893; x=1798635693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
        b=YV5T54pEPQCBDMOwYLNwbx8n5WQHCkRDiZY9/9XTEZFgXgZL0Ctlqe8QqFP1jJ4ciN
         r23acGuYUjJ5qdusFrbN4pOVETgriivM7e3ETsPSmhItCRevGRBHknfvEk4AB7XX2EPf
         yR+654BxBZTp1kFAvNCfmb+SQpiOAnylwYQqcfat5yvH00WR+w/99eHiY6qn+GbFeO7u
         ovlD8rjfgV9WIA4K7+EmGuXE6rLyghkMPmgusNJ+DyHDYIUbu6UOjM3ZFmdRXnJHtCbG
         is2WI6fuXUWIX8SNu7TmK4bPbQwGNi50rJrAGP/hOECeDXx/kWx4lYB6FT5Eo+1P8IzI
         4K3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030893; x=1798635693;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
        b=qF//CRB1qRp47bSevBX4ZZQwh78in2xy5QoSKeAQFMbv3iX0jojBFzrnUtxgG1DfAG
         pbrdVw8cN9fq4oS385/6ZCsAGOzuas8w8mM3ZZPR9V/GNMuN1Lln6sgkCbPGKwKV9dTw
         DBGoDxskXjt9tBh8MHcJm6DAu31yTVtN25kBMGnh6OpLxkoKuW5A9wA2jlwVMP6KMw9c
         M1BUy+uxwnxjNGz6OqUPPpJRUXuGrjTcP9uN7OfyxBKNxSpqai7d5y7ErbtnGkG/zz12
         osQOsKrpRM2HCpVei3o7cwWAuTRf/BRH6bYVGvGxeJJEgylM51T6iKRKxtFWMmPTYkpO
         sPpA==
X-Forwarded-Encrypted: i=1; AL+hErFkVAdwZBfE82vhm9lE1Dw3xDPw5FgDm/CkkL+NxCh1wzFvy1uyxACrcV++aYcTA97aXW/oInNz41Jd7JOi@vger.kernel.org
X-Gm-Message-State: AB4q+uEekMzmlbRm7rbkdtmNc9dzlSRCO/JzOueAOKSDWz517bKuLULh
	RcPilUKOGwT/kF1jXLQwxrdU6sXB7rERz9K9jGcbKyJ6w6lw7AAVZiJdLShS2uf5nw==
X-Gm-Gg: AZFdTZdvbS2V+uH9h/faWr10uGufKvDzSaNCLzglKqipGDPSIhKq2D/2vmdusWFmwta
	ON2eUEis0OlJ+xWLH8UbySaneKfJnxK/HGZXSd9r9wv62N0aHsthtj0mqvdtpDIQofbWg2MTyUQ
	KUiQIt4gHlL+TtzXMwHtTZttS65wASrp7/s8x75617sEvwBoeUW6HjwrDFsKOyPK9y0HdJ2j9TP
	WQ431aUXsu5tiyf/w1DsxAZi0vdxP/wTqanipc3pc8+Rhqkt1US08kd3jPblApIRKOUZtEV6uRR
	PPGxkJ9MNsyZz4iLnkhphuW6pRgs8J92estJ44lhqbf3wiVwUvowfSZlbyg0+tw9hMmcu0LVrxH
	/kuXnAkSa3oRxb9F/EkFy7hhiOw0ieJMIdn0BNj8W+jD1eRfSx9yvHDy7twlWrpUPMwoRLAyDjy
	gk6WxTZSlT+Pbuemqlk3YndFWK5tteNRiZfKZwew3jm86l9ELrf+c718MqDoerR9n+QrvPP4G0Q
	S3gCppdINvQcVv/5/dtEWB3lLQRdXEdX6wmr0fcLJuKkKzJ2IAIr8JxMdIzdAnjNu3SVmqUiuag
	Ik08x6J4jl9qrs8JLukGxjtTi1wX1UF/vog8wqr+A0CYGEVwcbGSHJWPx6pvEv86neWeAr/A3OO
	V85bH56vZVGPFQCm5brrEQz4xEqoEcoraWtOKQuKvLW/e5xa28jYynp4KGVSlsBkqzleowxafZR
	wKLLyuEuRj1OePCspIHpMmi0m447Vcrzhh38Qg2JO6f3d98qzazsSCYhXoMoPjN8MDAlzMxsWLW
	whqVGzoy7iDj2BhQeWCUdMDNTN02SeC9d4oaccW99sHTMxKCXDQbWSUM169vfWTuqLLHaiPvB3z
	ieB9t1cLyJneIMJt712s/om7QQQyky6d6A==
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr402068966b.18.1798030893253;
        Wed, 23 Dec 2026 05:01:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cc84csm325443666b.27.2026.12.23.05.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:01:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: varadarajan.narayanan@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	manikanta.mylavarapu@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	gokul.sriram.p@oss.qualcomm.com,
	george.moussalem@outlook.com,
	dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH v14 3/9] remoteproc: qcom: add hexagon based WCSS secure PIL driver
Date: Wed, 23 Dec 2026 14:01:31 +0100
Message-ID: <20261223130131.314891-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
References: <20260803-rproc-v14-0-a1f87b0b0ad2@oss.qualcomm.com> <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Aug 03, 2026 at 04:16:09PM +0530, Varadarajan Narayanan wrote:
> +	if (!segment->io_ptr)
> +		segment->io_ptr = ioremap_wc(segment->da, segment->size);
[ ... ]
> +	if (offset + size <= segment->size) {
> +		memcpy_fromio(dest, segment->io_ptr + offset, size);
> +	} else {
> +		iounmap(segment->io_ptr);
> +		segment->io_ptr = NULL;
> +	}

The remoteproc core never asks for more than the segment holds, so the
else branch does not run and every dump leaks one mapping per segment.
When ioremap_wc() fails, dest goes into the dump unwritten. Mapping
each chunk on its own fixes both, and io_ptr can go away:

	void __iomem *ptr = ioremap_wc(segment->da + offset, size);

	if (!ptr) {
		memset(dest, 0xff, size);
		return;
	}
	memcpy_fromio(dest, ptr, size);
	iounmap(ptr);

> +	const struct wcss_data *desc = of_device_get_match_data(&pdev->dev);

This is NULL for a device bound through driver_override whose node has
a firmware-name but none of the compatibles, and desc->ss_name then
oopses. Returning -EINVAL for !desc avoids that.

> +	ret = devm_rproc_add(&pdev->dev, rproc);
[ ... ]
> +	qcom_remove_ssr_subdev(rproc, &wcss->ssr_subdev);
> +	qcom_remove_glink_subdev(rproc, &wcss->glink_subdev);

rproc_del() runs from devres, after wcss_sec_remove() took both
subdevices off the list. Its shutdown then stops neither of them: the
glink edge stays registered and the SSR notifiers are not called.
rproc_add() here and rproc_del() as the first call in wcss_sec_remove()
fix it, as in qcom_q6v5_pas.c.

Julius
