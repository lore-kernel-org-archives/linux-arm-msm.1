Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577629;
	b=Dtp4jkjJBMQeIB3V/hrjJuaVbE68PJ7ID380xvWNuKKNBJNyt34NSJqVnVekd/rKl0oK
	 76h2iV9/7oXY3GurFpbPTvgTU6U3HrV9ZguRA940aLVyNqOKrqh3f4MBIZ5GB3Xc8UyM9
	 /TYOrvZG1VTYRBhZJefys/PYIt0lUOzhBXIMQCP7YQhL2uiP6438keLN9Hbk/0ELEil5l
	 jgyTUjSbmx4pFmQe1i7etVyEaznYtBxaHFvha70UlGyZeqzc7NTNy6qyJrLFp++LtTn8P
	 ZYrhQb8NiCLkfFGcwouT6/ZHAoQgwT0EyOo46AN7pD2JNGaA2wdDWIcHwjSBFBICs/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+6EntkJbUlCIhxkWFXOW+PJ0YH9jgQLbLLt6EJjX7h8=;
	b=zJaTuR3BwOI6YJ9XyyakSebHiuBK63zt+uKStAGjr1pnoHjCBf3hKEEaeTleYmfa1f/4
	 fsQ+ZbUyUAS5oyPYQX7N6tsHcDN+hz6H2pGVhg2alg1a9hCNlDkrZ1W2RpI5JxJ28ewU1
	 sTrjzqmy6BZSICi7MMC116VlpMHiKEqQrgpCa8jK/3gMFdb5Y35EMhWRNG1q5h2CF7be3
	 dXEVzHfG8ter2ByOjJVBCLHZ9cDFijkLTGv+SqjnZzFDruaTlrrlItT2wYSlGunZPHKmC
	 OkNbvrkhYbAr/7HhZEBpjn98OB8cveAyLwczOS25tgLxYD3+cS6vyOaoonXV38fgKkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ngrnzT2F;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0643C606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 17:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0643C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ngrnzT2F
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so4392609eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 09:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577628; x=1797182428; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+6EntkJbUlCIhxkWFXOW+PJ0YH9jgQLbLLt6EJjX7h8=;
        b=ngrnzT2FlbUTcL4FV7Mn96a3bhbFIGMpWyU0q5D6KnvIGyyzMelePhVg3tMFWEOPOB
         iMJ2ACgfgmyNlq8djilLqNAEc1p1pPsGZZ2vafB1rVa8ODn9SOFhKbw0N6fyUOMJNe6x
         Xg3FDNrZFb+ZCxNH5S3RDzQAOMy7zCBQ5oL4dHyXZMZ24tbR81i0V5NfGqkQgM4OVZfN
         /fOAGCupTaYa88pfR7Gb4muoWK35fb93R/dKP87qoUoES2DDxEg5NzzQLXlXuIgIN5Te
         cgbOfbzQe/Si/Y74aSuXRO/7HFRCd91/REsSYWSr6D5Tqfy082PPWL1/OmZJsvb0SR8T
         m60Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577628; x=1797182428;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6EntkJbUlCIhxkWFXOW+PJ0YH9jgQLbLLt6EJjX7h8=;
        b=OfGuXQwNyQncRKEvfZJZiM9jmLuE8JbsClpz2QwhJqfKia500Cmkcyv4rwHvbJmlcM
         xBiO7/Ij0ysh/pSdaU68GwrGVALjIewVvXtsTT6uO/0n9hrQHZEXQjJ3V290m3441m5Q
         Jgk52NcozBsm1cl/Dl16yed+WCBOrvUVEcA3wcqjHzT4VjqxS9fMi48W7ud4MvFo6W8l
         91qRh4GBDMMY5P6zzsDrHKLh2UMSJSlJ75xVCO5vFNO+xUy/MKuRcPpDTov7F3ZxIddC
         6UQJek1VSTXJWi9VcKgqqEA/3Xm5i5cuk3RU0adiJqPaekuTJd3e3HWNUqEL/HdCmCX9
         obow==
X-Forwarded-Encrypted: i=1; AL+hErERFg9K/NUAaolXhgYEJ4sjjyaRIpPbk8nx2lJjQ76G2YntHzpXS44WBjxYaLs+KAyiSh3x4vbg+TrBTUD8@vger.kernel.org
X-Gm-Message-State: AB4q+uF97bSCbvc2HU+qyR9AyLf7s7unOvuXFLLj2DW56E9eFDO+JWog
	/aB1sh+IsewFjm0HXUEi2Bx2esH1R4kwgiPtuY1WCYkcnGNxrc84npfqj1RjRKuEQ35cRR1RNxq
	vpebM4Fvc3g==
X-Received: from dyjt21.prod.google.com ([2002:a05:7300:7b15:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:65d1:b0:376:13e5:e8fe
 with SMTP id 5a478bee46e88-38751fe5019mr7537897eec.3.1796577627590; Sun, 06
 Dec 2026 09:20:27 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:22 -0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172023.3905134-1-irogers@google.com>
Subject: [PATCH] misc: fastrpc: Set .owner = THIS_MODULE in fastrpc_fops
From: Ian Rogers <irogers@google.com>
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

fastrpc_device_register() registers /dev/fastrpc-* character devices via
misc_register() using fastrpc_fops. When userspace opens a miscdevice,
misc_open() calls fops_get(iter->fops), which runs
try_module_get(fops->owner) to prevent the owning module from being
unloaded while file descriptors remain open.

Because fastrpc_fops omits .owner, try_module_get(NULL) silently
succeeds without taking a module reference. Although
fastrpc_device_open() takes a reference on fastrpc_channel_ctx, nothing
pins fastrpc.ko itself, so rmmod fastrpc can unbind the rpmsg driver and
unload the module while userspace still holds open file descriptors. Any
subsequent ioctl() or release() on those descriptors then jumps into
unmapped module text.

Set .owner = THIS_MODULE in fastrpc_fops so the core miscdevice open
path pins the module while any /dev/fastrpc-* fd is open.

Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing .owner
  fields across kernel registration structures and miscdevice/chrdev
  file_operations ahead of follow-up __must_init work after v7.5-rc1.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  An AI coding assistant helped scan call sites, verify Kconfig tristate
  eligibility and Fixes commits, and draft the changelog. Build-tested
  as a module with LLVM=1 (x86_64 allmodconfig) and checked with
  scripts/checkpatch.pl --strict; not runtime-tested on hardware.

 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cdc2627bdaf2..a8403bcb5a73 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2327,6 +2327,7 @@ static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 }
 
 static const struct file_operations fastrpc_fops = {
+	.owner = THIS_MODULE,
 	.open = fastrpc_device_open,
 	.release = fastrpc_device_release,
 	.unlocked_ioctl = fastrpc_device_ioctl,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.915.g69d5ec7298-goog

