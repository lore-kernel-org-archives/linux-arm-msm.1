Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728134;
	b=rOYIBxJ0hL0v616zf9x/hZb8sdb9V7cUef3pjkCXcc6vKcetIFXi1ZuKOFb035md8/o1
	 x1HFRQeAoafxUERJzmeHfMqruIYqs4lf3J2bwW4pMB1g+o2ykux9Uwn/nCdsCuOjpMioM
	 GQgEXGqjSsyPFOZ0GUF+ShICwAv41GgTEzGt/Hvx8Lnk1ziSCItzhXftF6R/XJK5OmSrR
	 bg027NJedEYD9YqziGoYnxq6AlWNRJH1y/if/NlfnI6EZlesbVlNz3HFcjz9RlnyxI3D/
	 RGfuxYFx8bM4jIDLN32AH55oO6QB4DBVoRiqjHVGIL5ZRSHJDtyZb8smZgLDRbMw2sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
	b=HrKI4N3qO1jLiTAGqVcxdFH9XaM7MbKK8kvC6LvbexWgaA2Zl35VbSnViiBle4MaRhWF
	 4NKiSJdK4Y1SPO0qJ/ZwB7bg3G59Vhe59NPYd+Yr1FBzvTbMfhkuPTeIGv1+EvUd3e8pj
	 rsMBIY5a8RexEJjfVJjiDuSnEvpL+qzgATYBrjXV82hlJPe8UhEIBgf54ztWeZAglIlms
	 wbKfAdJicsrjRfOzMO+JVqlNOQx35W/Z9Ep8jSm+SCo7nvOXSBW0dueO0ljFfgEzOtHo2
	 yqZViNFaa7HxfbshSkH9N4RjVNUHoe23cRkkXe0T0dFBpY/2JzCqmrMmPTxCHko9zXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Voq4SLzW;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E744C606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E744C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Voq4SLzW
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so47785855e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 06:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728132; x=1799332932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
        b=Voq4SLzWw4u6N/jAhIGArotFB7ptPcePrLcd/mjULTPOiwMUBkVNGzfMHjLApBw2iC
         Z+dHeMEyNeq3PR8LghzlWRaeL3sIyxR9f/gBtgT65QmJWpqCK3gEnFXrnZuTJLR4iBox
         uoaH/iqWesWXIWmUWsC26JTpfyk9xtP46tcX21obKArub5UGra2CSUJwJ+m3FVGD/91I
         17+soqm32eJJP8q8stpqjHVIvMwViKCkStrryMORQIb8mSV8+QDlwIvYdJdwO9HYTaWJ
         zTNNN6InHgvR1NVDNMPgsXPwWj+xea5pMPHac9Q481w2EqA4L9ZTIJIleQPixowCTVFA
         X+Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728132; x=1799332932;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
        b=Yw9SPGGzeRYDSt1VVYvN4gq00AOCSp88IzosR0r38lanq9Nkqe6S7OzSKGbM+y3IUu
         G3YsZbYKdXu09j+5jgyEU62GOZTzK3btKfZEN8dvWyczk+fwK3A8dg9akQJ/h6Oa+Q6c
         qAPs+LdMBMO40A8iAFnwBD6MTfcslr+eKQA0/U7NZn8PK8E4UTdEFZ2tlQkc8wzA9Hxh
         7j4897QyQFisWnYdbUSLA73IJ4j56G2iJs4OcLDL/wW/aF2IpyWTBIJxczq8evmgyAxd
         pkDPPWaqmA8W1Im1EPk/nCp20Rees9j4cmUCEpuETwthrS/f8oWJCis2uprMkx977Cmb
         PZ3A==
X-Forwarded-Encrypted: i=1; AL+hErF9Ec01F/n+ZEsh/BeYLghuEW8wndB/1fWrBTNJKk9JaEurieY68FaFJLkKkAgqnNec8pidRaVp6RryCUz/@vger.kernel.org
X-Gm-Message-State: AB4q+uF/6Esiqm6N0qO6IjlEuwuuyddPc7NGGQi0jkCCZ/CQUOKoPXx5
	H6JVpFIr8aSigO7nUY8tpwZM7ovf6j+ZcrvaQBUf644JhdDeUrKQrre6
X-Gm-Gg: AZFdTZevmh0ZS3icPxy63mGULr5mbBSx9yafI0QzSXTUmzNF12lFAfK5vxfonII9B5J
	pCiVVKd+y6/iTboXO1av0Si4U7wB0+/T/lJ+vzRouCIrfYGQ6AzpdoTASSo265T2HIZxn1Ho+UH
	P3OyVDezRNazyC95MA2GYYM9Cncpw5eOzp1KQ5G/IURGheWUZaCf1ONUka9RQ2EBgFpKs+5LSoB
	83rYKt4aB+8DquKRBsvTlxhdV3CSrthJ5NB7km2zlLZmycL6Sb2b2/G81ghRvPcMZq16kEbeF4f
	jcLL7bwSOgx3yB3xS1osEyWlleplzJ6ZxvmYo2coPwE0C3JHDgWQzukTmkEA9d+T8q7XLQFDeW2
	wjxS33paHNtb6WXRra+TZjhxU+Xipttu0dCnwv575g/8TEQp1VwfcU2RLHBQscDnaQkEGj7MVdT
	6S37DIXVTrG2Wv/4Oi4vo0NSLRNwl3b/tTQvDXGiZRrODsOFKgDh35xkOcfF8QoWDB/fyO2CJy+
	R816ayVM5kdQnFjSRyuHHrHN+j4Kh8Dj5lY/JM7VlRkI0/mBnlVHgEFIv/XI+HflWKvdQqgiaXb
	j/cUE221HKq8pfvXglFNZY6igkqWTYAB01oa1x2uQ1SktlRncxB0h+A3aeY2vJmuPaOOHVmkIJ+
	edlw3r80w6yeOsbWeBkdv6yVxl0LmBlzDdnlfQ0nDAeBM2JsJ1UP17Q==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr468289495e9.7.1798728132168;
        Thu, 31 Dec 2026 06:42:12 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm606882935e9.2.2026.12.31.06.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:42:11 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 7/9] tee: optee: execute yielding RPMI calls
Date: Thu, 31 Dec 2026 14:42:02 +0000
Message-ID: <T8-RPMI-review-p7-b778e68696d3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-7-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-7-975b574667e2@oss.qualcomm.com>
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

Hi Amirreza,

> +		if (rc)
> +			goto done;

rpmi_tee_op_call() in transport v2 allocates its buffers for every
exchange, resumes too. If that fails on a resume, the loop ends here and
the token is lost. What should happen to the suspended call then?

I only read the code, I haven't built or run anything.

Thanks,
João
