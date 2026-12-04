Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381286;
	b=0ZNcZ99Hl2cwhhIfEV9Q+sw1myTI23Ow7clqZxaC5HElVZ9HMiCWCsaxsLwcyGF+4umS
	 XVgSfYXsE0yuL3k2MPOCgXGCCna4D4iDPzU1jCIfuT/vTpdDLjZvSUH2dSwzFOiIaIMsN
	 +tG4ix2b9arHBUr5hagDgXpDfdyOrQuJn02o+TZbxbapwy8VDGhHJAugHheB84woRCsar
	 rqyDCePs+qPonKqkAxqXzMn4YgPKqgnSlD+4+h0aoVvQ5118acJp8vdyIeL4A6rjTcTsM
	 pRcXCwh1TlLgWVHvW5ltM0e1zXX/4nSLy9bK/xtamIbkGby3HhOpa7/MbWfwgLNzo9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=v9UgCa1Q7vdg7/lcFsE7jFFOY+JmCWLTtEo4OxnSBFA=;
	b=hdSaPCKl63RdZPA8S93YGno8AOpsJO7614UXFO0aMQ3YFQij4NFxhgqNEbGd+SG6C3+Y
	 pMUV/CsZTMjNyolA/5cCjR+nMLmzjxsuUkg4XiKxQsX/Ci4DzlPvOG1TFHRMIcDZhzC//
	 TitNL2Fh+/8vxhGLLNP7FPA2GR1WAYR5/E09Ws5NekI5QErjmXpsqLufbMwt7fWYUh1Oy
	 DougZUi+TN1GmHEdlHFHCPixWl40mhCGRwleSOrtaJSm+YUmyN13s/sGJdiMnznZHOuuD
	 oTHZL17HJLnZ9vMdH/eNGcZjV1ir8lRefZA7zEtVFIfl6apqdVfhzfNjyPyBp+LDjiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AbvVnQvL;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03467606A6AB
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 10:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03467606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AbvVnQvL
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so720764f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 02:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381284; x=1796986084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v9UgCa1Q7vdg7/lcFsE7jFFOY+JmCWLTtEo4OxnSBFA=;
        b=AbvVnQvLPURnfvrnpcYiPu17zZ1qKTpU9QtjUVOqFrD6SqAspUNaVmv4fB4KL7JUDW
         YR+OkaY1kdcXBN3fByoy5e9ldid5AhDaHdxb5ytJfuAhd0riiLvr9qsAXlCBfUpIeWIw
         /53aqO+gy9kvkanglHnXFt+F9cs+YUSsITWl7U4KKojAJKfnkquyjehVJgNjeOizwBz8
         EpEs+2f1K/2iH2yEqJjqnTjXGoFOhLZN3V3HLv6gHsLRsBShbs62fWU+WjZdGeL8pXWE
         QzPC45JUIkgwP2tyxdXxZI6YxOK5NFtLWHZyaMibWRucAgT6sX3YvLKH41fWSnagFnvI
         JaUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381284; x=1796986084;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9UgCa1Q7vdg7/lcFsE7jFFOY+JmCWLTtEo4OxnSBFA=;
        b=e51nN5O+NJl+XSkdpXntpNemaAjSAolX2D3DvsM6OMTsxTaH2eu6lZYCSp2p2Z/dnT
         RJMaEZ9S49Je0zwTa5NEaoHLjSX7DGK5tc6aeWntsOiLo0zc9td6Ahv8wVisdI0nX+PI
         g8CSKEakTPbhoV0gBngXweENsK13K0/4I29fgn0LYo67gbL0nQjS6q+lgtugrACqp++4
         ERxGUVg8VPEfNV7HW4SxAB9RZI4NlSAr8ARauPfS5IPkvUhs4pdBk9hkZdc2JFS7eMKn
         +jx7JRnKJYVctrNmXLUaj1K8SQ0yg77V+57TAEdpNGwI6TJU/20qS9fH8lBuRKnLnz0M
         fPEQ==
X-Gm-Message-State: APuU4Z+CErR/xLWOWBsP4BjotqsOdfoys16p+2rLoqIHFN1byVLnuLmQ
	JedJRvJ5+Mop3kDtSRbr7YBtVssPXWlD8ju+4TObnwRoW+bl0Jy4obpvLHvXrLSdHR9UBMrN1Zj
	OL/HnA8A=
X-Gm-Gg: AZFdTZdX/F5Awf2i9Bxg7kvAUdTM73mhYIAA5Sc7RZ9s0bBVCRUt7riwIjkBW716qqL
	2UwOEXsKktZngq1v0Z/W9jDMfBJtyrMeeAHZpwXHE1JsoR8N0qThvCg8huxAPdSDjmTR8BsqnuR
	teL+fm3SYTO4kN0pewzRWNY5bFH7qYo+hjPY6ae5kMugAFJOkkHEEa23qbnWR8IN/EzgbUjclVl
	RRJjRpj6yP/se85zaChCgQbdLBbDKy30MiEiN2QgyTZTQwsxu72DG3qmzE61x07tZ6ZXJ2X0+ii
	++GVasfTm7LM5tPaVFrQ7Nmferl2NJsNTSnoM8MCaXPO+u8OaHmYulm/5FVcbotx4vOY798GpkT
	wPI44PgIlbkhkSTCz36EdyT4Kmjmm+ZxT4QDbDFW81yuG35nI26CPuWtustT34V6fe28ZMDGWzu
	xLZEJpWIFRgn6x/px75LpdGcWebq4+n40okXKg0EZlk/BjY6RaUP6LrjjscTsPBtTJuFM3BpDcx
	QoJztFWK5ZuY4Y2U1KbS8rF3HS64lA2/BzEC1aZYD+/YhelFkYCVQWkNS0jCpC1rKP4GcLFTqx8
	VWqPycuCVm+p5i0iukiLZEwoetejLq5eSN2npewxy9ZbosrBWY5qGnsEn2KxgdDsCCMe6ZwF47c
	xB2jvbyzFIIu/1Pfn
X-Received: by 2002:a05:600c:8b48:b0:4a2:a3b:7aa8 with SMTP id 5b1f17b1804b1-4bbeb6eefb8mr31491795e9.3.1796381284449;
        Fri, 04 Dec 2026 02:48:04 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbea09a089sm85511775e9.1.2026.12.04.02.48.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:48:04 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v3 10/11] slimbus: qcom-ngd-ctrl: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:28 +0100
Message-ID:  <6a8cc72276b88eaeb26e6c97d415747cec15d3aa.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=762; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=bUKKKET8iAB+9wiswgonDfazZiU/k3oNZbUZDKVaJA0=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppOC0M2raAPRsS71IrOC/XLHh/XgZuSjGnRJ b40NPaF/Y+JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaTgAKCRCPgPtYfRL+ TgdFB/4tPuPj7xQPobWmKxrpnIXkO9cxIaGun/TzeFml4cy+8+s+mWfobSGo7KRvzZgBXVe12gj ymJR1qU3FFIhBSDTYDN4Z+9FwoV37EqXmUWTI4z8fjmHG3YCIbTt+EWxzXyHdx8HFxdf6u58d3h gxsfYXWIp0TDGL/q5AD9TlFqF/62a+keNFvP4b7DYigm9buCeJwSzOy3zGhefmwd3INndubN+v3 rdJd/bOwnObZ0q6UD/+8iwttbqPP5RC5hEpUSrbmGte9B9gkA1eRjW85djeFeTTbHjMFPLwmlsS QiUegYb2zfMpwYB3n0ndRRQAc1v4dqfCFoj/NzwWQ+60lk/Q
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver is expected to be bound to devices using a driver
override---see the respective use of device_set_driver_override()---and
so should be allowed to match via that mechanism.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/slimbus/qcom-ngd-ctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index a29e57303046..5ac4dee87f6f 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1849,6 +1849,7 @@ static struct platform_driver qcom_slim_ngd_driver = {
 	.driver	= {
 		.name = QCOM_SLIM_NGD_DRV_NAME,
 		.pm = &qcom_slim_ngd_dev_pm_ops,
+		.support_driver_override = true,
 	},
 };
 
-- 
2.47.3

