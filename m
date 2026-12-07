Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675112;
	b=WaOMEKy8+M7Wts4BA8mg6lRFDS7Fmwx9xZZYJDTn8Xc2yrsemvtm6kGllQhsi+LZVZmv
	 7B71mAoSKW9Df60aQYQB1YxMa8juTBHWhQPRJXMJc1RqAtnkOIC2in0BQdZsWd0Omzn8z
	 IZBZFlL1UHcbzqSKUge+b3YT8i52M9mein8c5O9TBIgJCaDVMd/mysP9OQTU3KmuUp0vL
	 mNWkwypiQChb+l3P1eXMvbKu7gYqev9mi4xHDZcYt1w3nqJ8pKsUuCQ5XYhreXTXL7apd
	 Q+FS7ijUB/siR59jTx7iY9LbXorUlo4Fq2itUdPgH/vN+wZ+qXDRD1Gk5rMZmjE11ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
	b=iSDs3Rp+B8MlcEl0ZGo2DvS3xT80TdI55w38bw7GLz+a9//hFbtacmatcX62c2ZuOgfZ
	 KV9l9OoIvYlyLIZ1zaHnfWDUuzHMkxwste4IEZkphH94US22Xj8WKnaz5xahN2yFKOt6Y
	 Xl0xLnRgeGQocmevdzuKTEi0vPMP3zTgIrrslQ95+NmFUxy0R4avgXYifNx15nQ0MnHyv
	 U+kT4OPu4cHLSlPQInxTOdfA0og42TgaLbM7VyW7zCZmCt7aK5afjgIX4s1RjrJDr63fl
	 HoszHJx4R2cM05HkFY/JFOrww64/5ppH0TALmQT4Eomwu3V4aIzWZT59yG8EbbBvbXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1nAWQ7w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD3E606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 20:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1nAWQ7w
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b10d24345dso30978717b3.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675111; cv=none;
        d=google.com; s=arc-20260327;
        b=BX8noq0954YQ84esJfLwXVyZeQP8cndCGklc21Adi3CH9nME1+vQdBOsZrcFSNmy6B
         e1YLOIlfD//UFGJnorhSkcKYao9hVTTLWLhFw8KnZQloDOY9WP1aRP9wq/VVoMqNMFBe
         eDyS9yNzv5XgU5JWkvACmrnuWDaTKt6YGDevBxyYJJK4AfWJrY6XeIlVGG75XorRf+Y0
         QmeHEsUzg5uKtLkewXNCWXdL3YzWUyt7ek/vWpcON8NemtQrbAhy8T/nuxCTmjQvRDU7
         RwJgUWJ062iuzKFLRAX8uJNlkRcatyU2MSGzxMCRrqviiE0yT8trjpUj0Q0zU68N4V5I
         xZNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        fh=4gh2GJznUDxzjZXsVBR6Wl3KBBXJwBM1G0s+qFizNOw=;
        b=CMKx8ruOjo/LMsBSDWSMnT7Nd6RVImg/gTjZv2A5SvU8+tSpnZ0haT3ULCcl50+QK+
         FQ6Rufk0u7SWI8NJnsB3f54RDwj1bo+m9Jd3bpLSAFvpgP0SKfvCWiGEAobX9ttuW5st
         bshggZ+T78N04x6iICTxqe5/W+ZjURUco66fqm3oi7GGSN/xW5cppWjdesSFcAbLXGr7
         9f3ogIH+JrZaY2RNL5XjfhLRDb3iTAC9Kz4z+rw2Frsbdmk0KokPNMhkuHZv+LZVe+cx
         wah/WUK1r12njdMGdd8UarbF6JbQtC7eHC3eztVxCgAtSu12pam/12sC74ArsLAXgr2j
         T1xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675111; x=1797279911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        b=k1nAWQ7wVWIDZILUzYNdTOqQYoyoPGEfjWZiXMcRY95JF4MmMNc3CHSS9ZUlaMsbXX
         0QrLlsLEYDrDl9qmbMLnK051/1OFdx4gt/AiteA0xFLPKJLzVekA1L8FbLuKonDIEX0H
         Nko/Z9P+8Y/n0OhhXv6FPyk2fJPXnc1fpoL+x/jtihsg2ns/66qJC3DPUd4ndhK21rCK
         r/1uTy1NShhT4JzGBo0yRxee0zcGa01ISdipFrDbJA+nOAzA68+x9UnLrxiVSnrdO6I9
         JSrzon4t9zbGIbdEnpr6gGaHkSrsr0ZQ/A3LzAODvo2z0abBUiVX7Z5Uxh4jhK1/YFpm
         mgSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675111; x=1797279911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        b=tExLqXBOiA+sH0Lz7AcdCI/WfH75zfkQCn6FHeW7Q8TxD83YqUCr/QwqCrsnZdU3Jr
         t5Y2rlN5zZLlWkHct6gTk14TjC98BCC/s0ngEZBfRjYev08zpKAc3BYISf71Ji314oIl
         fYgHKmr94SuCEMPb/07bnS2+4ZzgEnQNVAob+kIj0wtpoMpLnptQsEdHeIr5A/eUwa3j
         qJNQVozXlFJoFx/S/w8bH9wp0s60RD2XA2OrxKZ8mOEBtcdOQ23eJBEN/zyR5kmjSx78
         MrNE2SmcDss3jGSYOXAd5CGxCcB5hjpSWjOLnBnD1QHYtVaUYSNAOkY8wIqJXmTgGbUX
         1sCg==
X-Forwarded-Encrypted: i=1; AL+hErHSIwXXwM9B3uoUGgs06jCK/c6YKZGe2ssY5k2ybzptMhPw0mXhQWjtGv6y7yh24p5ao7n8UvGloGPx97PM@vger.kernel.org
X-Gm-Message-State: AB4q+uFyIDKEIDev/6h5EHIIKVYcIMRNhQ46+23i59khPIrmgTYrs2CS
	F7/xANIRXKDbIaR/I/6xg2JnnKwU/GiNjSzmev8MXp8WE+R854Ekq8HLoeVhRyxDZNlVRT8BlhC
	+Yv1kqdAEF6Rer2StMq8JiOrtLeLTV80=
X-Gm-Gg: AZFdTZcU1WfLF6Sr9Vck/ewxpsWcmfIHJllXEtyZDqVef00M2yfuRrU6FuHvy1VWPCv
	EFtYRLmwDmGATwpedJMJhiPx77EEmmmysWaqqizUfi0bNOiiu6aHoxAEFS7eDCx2p2BOvyqSSzU
	EhTsQ1yGAM+2eZ8WMYZlUazcLF0Hg5bO4ojeBgwGTQ6ASWclf4piA4KBPHetjeq+fbxvEbu8hJn
	Tmx2cZLyFn7QcqF1j267pFY2/v8cFLIhNawcw1qUAgMcDn9+vAUKpT4d2C6wf1YxbRGaMg25OtU
	HM38Rqf2a6gGe3CJEOqslUa1JrSB/OEi8/ZrHfEh9L9NnZMYAjwwbiyZLtmymoP2LMa9mp1jPmE
	6JVw7tMAUtbolfBj5MFUG9rVUB18WlpKqJR5vj2FGBdX+yL4QjNYUSXzOR3UMUSz7HG0KkBbn9x
	NaN0o1qIaxMPp8Qb4yJyyQmEBdG0BQwBOxr3wevc8lSI4WBQ48tgBxqQuQ
X-Received: by 2002:a05:690c:6d08:b0:8b5:94b7:2c47 with SMTP id
 00721157ae682-8b660d7cb28mr52201077b3.41.1796675110907; Mon, 07 Dec 2026
 12:25:10 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207154915.2417-1-lee@kernel.org> <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
In-Reply-To: <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:24:58 -0500
X-Gm-Features: Aa3M54oCXGw_XMsNmqs7nwTL9tCuGfLm37rppdwHAfFi7kauzfsly6-_667iYYM
Message-ID: <CABBYNZLwvtPf=7wWiUq0Uf6NoRHejduumMcQ+bjrtQAOSu-mwg@mail.gmail.com>
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan and HCI drivers
To: Lee Jones <lee@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Alexander Aring <alex.aring@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, 
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, Chris Lu <chris.lu@mediatek.com>, 
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, Ho-Jeong An <tedd.an@intel.com>, 
	Johan Hedberg <johan.hedberg@intel.com>, Jukka Rissanen <jukka.rissanen@linux.intel.com>, 
	Kiran K <kiran.k@intel.com>, linux-arm-msm@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Ohad Ben-Cohen <ohad@bencohen.org>, Sean Wang <sean.wang@mediatek.com>, 
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Mon, Dec 7, 2026 at 3:24=E2=80=AFPM Luiz Augusto von Dentz
<luiz.dentz@gmail.com> wrote:
>
> Hi Lee.
>
> On Mon, Dec 7, 2026 at 10:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> >
> > These issues were reported by Sashiko.
> >
> > This series addresses ten critical and high issues across Bluetooth
> > 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> > driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> > reference and device teardown serialisation, Intel PCIe ring index and
> > NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> > lookup safety, and Qualcomm memdump work cancellation.
> >
> > Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> > Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> > Cc: Alexander Aring <alex.aring@gmail.com>
> > Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com=
>
> > Cc: Bartosz Golaszewski <brgl@kernel.org>
> > Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> > Cc: Chris Lu <chris.lu@mediatek.com>
> > Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> > Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> > Cc: Ho-Jeong An <tedd.an@intel.com>
> > Cc: Johan Hedberg <johan.hedberg@intel.com>
> > Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> > Cc: Kiran K <kiran.k@intel.com>
> > Cc: linux-arm-kernel@lists.infradead.org
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: linux-bluetooth@vger.kernel.org
> > Cc: linux-mediatek@lists.infradead.org
> > Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> > Cc: Marcel Holtmann <marcel@holtmann.org>
> > Cc: Matthias Brugger <matthias.bgg@gmail.com>
> > Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> > Cc: Sean Wang <sean.wang@mediatek.com>
> > Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
> >
> > Lee Jones (10):
> >   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
> >   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
> >   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
> >   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
> >   Bluetooth: 6lowpan: Unlink devices without allocation in
> >     disconnect_devices()
> >   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
> >   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
> >   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
> >   Bluetooth: hci_bcm: Avoid dereferencing freed device in
> >     bcm_device_exists()
> >   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
> >
> >  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
> >  drivers/bluetooth/btmtkuart.c    |   3 +-
> >  drivers/bluetooth/hci_bcm.c      |  22 +++--
> >  drivers/bluetooth/hci_qca.c      |   2 +
> >  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
> >  5 files changed, 120 insertions(+), 86 deletions(-)
> >
> > --
> > 2.56.1.915.g69d5ec7298-goog
>
> Sashiko flagged 2 problem with this set:

https://sashiko.dev/#/patchset/20261207154915.2417-1-lee%40kernel.org


--=20
Luiz Augusto von Dentz
