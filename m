Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675057;
	b=SoDZsLYOcLdkV+MceGoLqal9dgEXI1dUpSVBrXV5l78CpWHxuNDcfR+uWoGm+HZUfHy9
	 O+RRYwA5gP0npYHw0kakvtzRUgd6ds4+f7qLB9xaRiLf8keBKRYOXm0pNfu74a7ljsgie
	 B+4wvUWf0TvugOFti7cJTBLSdzCdUS6oD4lA9EKObFTmuv5tIL4iT7Mg1PlNA9hj9sPId
	 MaQfMt+YrwdNa6luCLhbrMuehbdQYgaq4U4ecAQ6JZxSeLDWnF3npvA2RhAJGYH5aDFiO
	 WeUQRku9wOeO43Fw+wFMDY2tOSh+th8BmcEzG4cUMDnzA7uCV9KV5P65JLiwUIHRGEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
	b=qOvJoJM74a7jItmRMhohL+ED7Djtsya+G2xlOq9bybc0etPKDbpsHHddpi82Vbd1hMdk
	 42Y/DbQwLqIPmoxbZ+/+mGvqMs1pzRF4s1/6A9IwVZW7DqzEaZ92dWw9HqeVq/NR8zeT9
	 uIo25dpL6Ixw1kUw74izKXebpv9a+t99T+AfvrEIPX70FqtCuOm/I3TexXSCsduBVmN9E
	 HXB/dTdAQ/awHU17XK6VJ0j9ubZDs6bkQqlhVSXibuaTMIkgsR4lBedxuNt1f9NAk20RM
	 16DkwQgqtP1PkJH+fh65m0+Z5fysQfnTPn8Ss6a5RzZ/rlJL/3EX2rUE/NigwEZHvRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDVjQs6f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D674606A33E
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 20:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D674606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDVjQs6f
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b502b9b702so37622537b3.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:24:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675055; cv=none;
        d=google.com; s=arc-20260327;
        b=LZ/sRIdQD/tA9Q1LNFsTb5QQVIgRW5WBHJQOwiTtTIBgPTxTQjqTdLYSc2bznQkFJf
         buHPbDbUSxBeTdn3g385PgI4ikR6/RWK3BCXq71V3hszD9fg7MnA1YmZa6WLvtNmglKu
         VmkrNMXkoO5Zrtm9JDFaY5rrnh3U3tMFqKjfvjaa5bYenvPLffGorb2p3nbE+DwCr5Uz
         VZHsxR/lKIqiNvEMbp5kBR2OoarrZ2gRvg45rZeQVdjlCYUD4olZYMlm7hrQ/8FFvTIB
         QMtUaKLzZfK6hHQn55q2E62EJaRqBXdq6P8UVfpwVCHh6amwNd1vV5Yk2xg4oNFO/NUq
         9WFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        fh=QzEMVAMh5WPCvwYqRKqvx62hLNpG+pIOI6dnwxKNHCg=;
        b=iUYG9e9AE0071HQdqWJo2bxKEnaLmnrk59YpQAvBB0pfXtSYv013CTUL2U/CA3dpR2
         /uSFiupKoKOHrf0R3SGNI5aMYd/8cQ2cGEZKysyB8rQSr4Ek3olP5ecYqDU5Z2ei+Koz
         ZZPcPlOQfFWvy7wOgxThbSLHUHGMMSrk/bBWJy7SMBRjIpnOUlhxgNFnWY6gVMVGg1PJ
         YXxJ2zDXFkVpFYAiW+9mYpxoYCT8C/w38oFOV33pzyonU70JGskfgNnVAd4VApUCMeLD
         JaEHujILFMPQVA3OkMkyvoS2fUnBWE3HbaD/zIkfAaCLkRgSEYzia05ExGTmLr7nAosJ
         ILRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675055; x=1797279855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        b=SDVjQs6feyMNcwegFYHADSFU11RIeEnV9Ct4XsXjErtBTROrkhomdbDyfudTogCRlq
         8zf5qYXzLaGPx5rVrZ73jc8dHaMchY4en5NkJFir1cuyWOxFhT1B2t6blaq8QgozBRw3
         4DfD5NaTbvR1aKO8PSWECUcmoUYVhGFd+XpjtKb8YF1aP9bvDEpiTZ03KTTlwPYdP02Q
         YIurm2TB7Vz11KyqPoNirrPT/6LojdYPqU2vt0131qgfdoeG+IQQpCRysLyZVAcBxedY
         nW1ATuMFXVlaMOz0n8e3zL2mbzScd8PFLYapceUjkJkMQL3Vb/cqr8NQF06sp3Bk9wvi
         lbuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675055; x=1797279855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxGIamrMpTEYAo/1dbkJMiTb8PTJRRQQUu47I03rcRE=;
        b=pdZn4tgtGqNhHgFQRxMqzHqofmAcjxmWHXxNVnClNjeQqiX5tq1mnCRtfob1ywzurS
         R8E766dsl8EfCXy48ANohrwicAjxhT67qq9jpTHAB+VXJKkIuCiSiPT9Bnf+jqPi4fOZ
         rmFpw/0zm1hJvncCpp0aiKd+6Hdw+sdC8fSyzGxlWgftN+s2rOCbVNBZkxenf2wznVQ6
         IBcJQ+0l1RMVKu1sO5dnmr6PKoJJMkgsIcBGggVg0tqOCzSOoNDe56g0irVt6bbvKmFm
         SUhVnfwgRvZM87aEDFm3XP5HVpbsMeG2fcvJhiJyXQJwihqAdDyjoKAax7RRjK2D45+Q
         arow==
X-Forwarded-Encrypted: i=1; AL+hErHRIavwmug/vQKjcJASDiJA65fD9rnt8m0yy3eJtpVva27odfbxbYsocReAVz/Oejh2lvNxZBG8HgnUmB2s@vger.kernel.org
X-Gm-Message-State: AB4q+uGdfWho457EqOLozROD4najbzfj0xnWDUw8WMVpf4V7WJbu+/5W
	SaBmonzYjNObenWB4pcJ5xOjwHrZ1E6YJclsiLIyrsjrhGoF/XpRIFrRBkwk89fQ1WMJS8U6jTc
	1fPdNJz2AlMi7pnf7793BigvvRsgfqSY=
X-Gm-Gg: AZFdTZe3B3fS5XHJpqvopjwRgb4DDVSOn3cPErLMxGF5ipkqwZx9Qt73ME9B2hd4rtj
	+ZkZJhgeYOku9nt9P7PWQ90mGxw0am9fM8l70qH2aKU2nPhuNjl8fO+kc1CdsiQTQuSgF4iAkjU
	DUo3jPa4AYLXAx8s3mP6lAbJDMy/gXaGZN4jrVhj7yWO4dg2NJs8J3JPQhuiys1IpjRstgtwuvg
	brHiz6w4iUe3s4QhuqPF+WUmvU1BeXx7LkWBUkJNBLa4+9LLJ4jnKlwCoM74XtHipBmWEBx8fyT
	uQCnmodoAJNNo8M68Nrfp0Un2q/c6neJDgteMx/1bJ9in6B+oHPiDIxacE7sUoKW8hyDLtpFlf8
	igDmth43QI0JYRXRDXunN2KFTDPuRLEsxMLRbFATZL8DiDPVFohOfWZgmpd90N1XaOaQK8G67nv
	i9nTUMSS6Hf8628M7S1uGc3rm87OfTsHQrBDgftaxZP+Dp1ubQdtRhk16JgQcv+BKASeZCbkBYE
	oa6rA==
X-Received: by 2002:a05:690c:d17:b0:8b5:ede3:ef27 with SMTP id
 00721157ae682-8b660dd8f27mr43063607b3.62.1796675055270; Mon, 07 Dec 2026
 12:24:15 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207154915.2417-1-lee@kernel.org>
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:24:03 -0500
X-Gm-Features: Aa3M54qkipqkbWHTd-ps54JdUG6Wnuy5siaonkeP3lECBg8DhbhykoTcXC9YnhI
Message-ID: <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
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

Hi Lee.

On Mon, Dec 7, 2026 at 10:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> These issues were reported by Sashiko.
>
> This series addresses ten critical and high issues across Bluetooth
> 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> reference and device teardown serialisation, Intel PCIe ring index and
> NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> lookup safety, and Qualcomm memdump work cancellation.
>
> Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> Cc: Alexander Aring <alex.aring@gmail.com>
> Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> Cc: Bartosz Golaszewski <brgl@kernel.org>
> Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> Cc: Chris Lu <chris.lu@mediatek.com>
> Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> Cc: Ho-Jeong An <tedd.an@intel.com>
> Cc: Johan Hedberg <johan.hedberg@intel.com>
> Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> Cc: Kiran K <kiran.k@intel.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-bluetooth@vger.kernel.org
> Cc: linux-mediatek@lists.infradead.org
> Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> Cc: Marcel Holtmann <marcel@holtmann.org>
> Cc: Matthias Brugger <matthias.bgg@gmail.com>
> Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> Cc: Sean Wang <sean.wang@mediatek.com>
> Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
>
> Lee Jones (10):
>   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
>   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
>   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
>   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
>   Bluetooth: 6lowpan: Unlink devices without allocation in
>     disconnect_devices()
>   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
>   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
>   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
>   Bluetooth: hci_bcm: Avoid dereferencing freed device in
>     bcm_device_exists()
>   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
>
>  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
>  drivers/bluetooth/btmtkuart.c    |   3 +-
>  drivers/bluetooth/hci_bcm.c      |  22 +++--
>  drivers/bluetooth/hci_qca.c      |   2 +
>  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
>  5 files changed, 120 insertions(+), 86 deletions(-)
>
> --
> 2.56.1.915.g69d5ec7298-goog

Sashiko flagged 2 problem with this set:


--=20
Luiz Augusto von Dentz
