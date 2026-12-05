Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482852;
	b=1OuxzLt3vU1Ge6vtpns7v6DQ6TsNtOlFxs5mPSX3gH3yWOdW6S4j9NMB+7wVsXCw0ixQ
	 3LLHTi9Md2fy5Be0i6sbyUHCA3Pjy8sZzjwlhaD+CDY25kjY2tdv5gkrykup9h4GDGro2
	 ofiFeyhjdJMJYR+ZrmcK83rBhUXB+ik26MN5kggKrZTXqMKbycI+QM+INIwPRcfQxEAdW
	 j3B7h5V3Q0Xhz44R/yWzKH9OXLEZJNGVs7oMqajgb35Dtn6/rD6n7f58NMlg8mGb3dfBH
	 k204qpF1WHZXFgenV2w1EBA1hhu5uABIQxDbyNy4h0SnaMa53PnBuDSAjM//T+Zrr5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
	b=ilpwZa+Kt1hNchU8dYPwTI98p5baHF9lPn7pP4hqAWFWR2keCdAAiku52qbUdD57ZmKK
	 ApJnMGT6p81oYgfWtX+VgYCYqE8aNvlvtwMS5GeMy5oyReJIe2wQacnWNgflhKINWr4TY
	 0A/k3eLfnBS8UmnZ3eAYRsgpfnkJEEHcLbjwIz/FcP5FvUGacsCa2TEAAuZFJ8dPCiwqc
	 5JQXz2P534eM7E+ECpux15GxdOtj809P2TSq+GXRcdSgmxNnrRsedSejLQqT8YGkluGp4
	 ttoXgdXjZSfNbs51AWmt5kUfWHQE5FJyM7SLW4znIbxcDRe1mRE0ofko4U3et2YvLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WrqhxBKM;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891A4606A335
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 15:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891A4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WrqhxBKM
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so2715910a12.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 07:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796482850; x=1797087650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
        b=WrqhxBKMMrSgiPIeqJRsUAQcRfU/Xnnh2mgNFfDr6FC+8/yISSvoB8vjI4SkvvHI8t
         wuR15/oOWZP+n6/hoJfx1DCYpeJDG6rvehiNnu2vp62hhDHnRUNh2fje9n3xfpbbrOeu
         033VIg6z0cSHUtNK45j0Msk4FHPzSC7+Tv/hic9pt9N3YlX0kHVMcaOKocEwobbUIJte
         cE4j76lEseXRKBY6xXe0BIAl7ApQIJz2e/51DG9v4bN9lMAxDy5Fd1KeczDXiC5pGSZz
         jUKurUff9SadDkKvnmqMQ8J7f6g7hG9B12+q475lkurvdUtM7xM3Jjwo9YprtBTmO+ej
         77AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482850; x=1797087650;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
        b=bqWMszOcEYWgpmzfy5MfH3F5MrfHztLHoj6J5+g1kCjJhidt0hDm+Jk4eWWX835Yv4
         SVoO4VDIbTIE2DbJCUNesZAdfEOKZ4cSaxkXW1AIgrod1J3ZJS4Y1g6NjvI4J4t5qWRP
         BpWuGixw6Lu612j5Inbv4JRqtMQ1lHhJg0cxyDD2fjFW67dgsF6TpA03/h8RUfDtgGzF
         TnYCIgYT39T44Pa8A688O6kYil65e7kmt+I+5G3XZ8dJiiikOakSExBTUs3zZeaAUBKg
         7BXbggj9Zp0F0mrBnW80+JIzpTnxVPUB9nVCBiN21Fz82XHsjo1GLuToTA0j/zSbOb08
         70pQ==
X-Forwarded-Encrypted: i=1; AL+hErFCqIUGEgkTYW0KtiEt/vc1FRmUAVaU1JHf0AvntsCe6z1stzRz9/AfdnsUR9jmihl04u4m2J9Pg5ZAcmv/@vger.kernel.org
X-Gm-Message-State: AB4q+uHUooahVdFQRKf8/r59C9EdOKlNS4A7lIT9UmZljgSdzf/6nEQh
	2+cqHgK/6YjvNmumED4uf1i4wJq1QTeqf6PVqSQjH1KcobxgQeq464qAFtCGt77AsQ==
X-Gm-Gg: AZFdTZfjl2ADRlPVLL6HgO5gzMSai+W8BzITiLBJlZ6J7wYyNNwNbvMALrkCwz1rFY7
	WmVSp/3zDLua/v/aD7rfCTfwMgqJRgJAZ41hbr1LvRKXfPZCY+Z2CLZizhNBACQsNsCRBJPegoz
	YbDfuU6ajhCuCxtbIoQbEkqpytBNP0GvH39TkzWNjULmPN34N8BBvEDelu75LfA4sJxZ+Ezyokx
	/U6Eqd3fz/I+CTY5risYuNd3ifGTg5X1CkAMTWNHVsII6O3vKt1TSOxFuX5ezjrPYwgTXsHPjIU
	/3le4aWjw2yRPuuZAE0+549NM8DufRQoImXfJlWs4DKm25QLTOcdcIidgL8PKObVAh7pSAN6Xij
	2B+SsHsSPH0kcstK9oZgFXCkMGhLDS1Rys5dI/V9kQW5FXe8JpuHfQPgSaFnQJ+uzAxULzTpjym
	dkCQ8ZXGTknkVTNx6eCbVqaCFIX+N5wftglnqcpH3rTXbYyuloTc+qX1Pgnaa8MYKUzftM/A2n9
	vmt6WmBEk/OKy22bJITN1z/MZca9+0RST9wLu+HxPciSU3L0/k1I9+KN6w5AheTaglFUmOSrvxs
	tk0E1JhE0pec1a05vDyqLxmr48U7PMds24eyWHzSg6Y+vb7vc1/shwtRJkQtmk/9a8JSCfWxLCI
	tmp9YmlmKj9DdRBALFMmMPMcXCp63OtijN6+aQAhYIPXrLcXRWztSYPkHU+dNXFSg81vb3Nu4zO
	XSSUGessyMFW9ccoj9pR+Emgid9kgYp7P4GG3SSLG5Hjf9urGLIDR1godZqhlLJs0KmrJXjAUfb
	1WHVw+VWZU5YGi7xUcjuRGj6QpkPQuh9BV9g0730B5vCFskhnRXXywfr2LakrkvfWDdLRFr4ErT
	2fuXwQnBovLw2rMew7NYEwp/ZXg3a+NYCKCutV1BaKPzyc1v0p+G0AxGzAb8X2s=
X-Received: by 2002:a17:906:9f8a:b0:c4d:31cd:9dec with SMTP id a640c23a62f3a-c526246ae20mr328645666b.30.1796482849852;
        Sat, 05 Dec 2026 07:00:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3805a6sm252900266b.28.2026.12.05.07.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:00:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: robimarko@gmail.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	konrad.dybcio@linaro.org
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
Date: Sat,  5 Dec 2026 16:00:47 +0100
Message-ID: <20261205140000.cpr4-unbind.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201213534.343361-3-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 10:34:15PM +0100, Robert Marko wrote:
> +unreg_genpd:
> +	/* Clean up genpds */
> +	for (i = desc->num_threads - 1; i >= 0; i--)
> +		pm_genpd_remove(&drv->threads[i].pd);

i is an unsigned int in cpr_probe(), so this loop does not end: once i
wraps it indexes past drv->threads. Any error from cpr4_init_parameters(),
cpr_configure() or of_genpd_add_provider_onecell() lands here. An int, or
"while (i--)" from num_threads, fixes it.

> +static void cpr_remove(struct platform_device *pdev)
> +{
> +	struct cpr_drv *drv = platform_get_drvdata(pdev);
> +	int i;
> +
> +	of_genpd_del_provider(pdev->dev.of_node);
> +
> +	for (i = 0; i < drv->desc->num_threads; i++) {
> +		cpr_ctl_disable(&drv->threads[i]);
> +		cpr_irq_set(&drv->threads[i], 0);
> +		pm_genpd_remove(&drv->threads[i].pd);
> +	}

An unbind through /sys/bus/platform/drivers/qcom-cpr4/unbind, or rmmod,
runs this while qcom-cpufreq-nvmem has the CPUs attached. pm_genpd_remove()
returns -EBUSY because device_count is not zero, the error is dropped, and
devres frees drv->threads with the still registered domain in it, drv,
the MMIO mapping and the vdd regulator. The next frequency change runs
cpr_set_performance_state() on the freed domain.

> +static struct platform_driver cpr4_driver = {
> +	.probe		= cpr_probe,
> +	.remove		= cpr_remove,
> +	.driver		= {
> +		.name	= "qcom-cpr4",
> +		.of_match_table = cpr4_match_table,
> +	},
> +};
> +module_platform_driver(cpr4_driver)

remove() cannot refuse and the CPUs never detach, so drop cpr_remove()
and do what rpmpd and rpmhpd do: set .suppress_bind_attrs = true and
register with builtin_platform_driver(cpr4_driver), which has no module
exit. The platform_set_drvdata() in probe then has no reader.

The APCS device link added in probe is a managed link, so unbinding
qcom-apcs-ipc still unbinds this device. That driver's remove() also
unregisters the CPU clock device, so the fix for that path goes in the
mailbox driver.
