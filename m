Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013815;
	b=kAdhw3FJe70KuYQkk96skk0ocxnqbaiYPTUKXUZWzHeS1ILpn1nuv+A+TyitkH5fpbBX
	 EqawRQLz4jf4izVFnYuD3BasqdPkrvFRIAEpmDFpT5WCzNExIMnqdNRaPsiTNK4+NRPfx
	 9VYqfRboN12XqMrllnPQU32Mb75/543TvGZn/f2vqL2PojQO3ouE9VSbmQS9LPcnjK6DL
	 FjA/XWkP7JFTEYC2fPpQdMQOUWm7v5Naisr1PGGkzqenY8ha/Zc3Wkhtf5ZAn/FY1+4y9
	 SG43Og6jND3dNE6O+X5CFO5/TnqeuZaKBe1GHIC8PZkxvfaGg6XKWeNBDi48YRQ39ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
	b=uhR9gV5QM6kWZkWm6qaw5GpRIZLeDC9ANioRWR+8ztWzIuMc2rnUgy7hJBBnctkP5R0k
	 c1XKYJxEHH4POXn9pbakIsjwFr5pawFZxljVqDFaVDFxH866v3gIfxxsRvh8EpkdxumGS
	 ikQ42qT4DyrWEMbFDZnpZm5bRVnfDVA0FxtJafn2fXo5MEMrjAWPZH6SpQQiNQGUOz/WD
	 vgHDXhHpAPkjHA/44VK6KB2VPhpcXkcDyNs1AiteQoWQP0vWDVxhXHrietDXv0PkvaRh5
	 QRB4LUZea8achGiaJkEyLiGfH2Gjpbca673o0VjvhhrqlH3aL8ub3su2ZpUQaa4w+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3SGJIbt;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC33C606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC33C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3SGJIbt
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1123491f8f.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013813; x=1798618613; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
        b=G3SGJIbtkrMIDG2wXbBm3hiL9CCqyJf9w+4TcOj6TXR+2JvvqnLkj54xig3XSnpe5Z
         ZZ6zDJjxNpNu+oULDNxHQOwCKbb36iSjaRfnxLiErIrnLevk1wanQUY1jjfYkQRceetf
         sW82SNkF8pK92AD9LAc9mUM+ZXCTLMj8LeAylRTYTl4qo8NZ1EtGjuYm6bz4HY68kORr
         whgTWB527VSwUArr0VxXaPxQ1KNKatO2GzBgzeU/rjDIjTpZMMGqsUkv7wPa8tIWc0I+
         gc2ZUIRdOY/bka2lMZyXu1BgzkB0aLy81VIZD4h/RfmuU6CY+uLG0Zxw8OS/oBGcMGbf
         QQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013813; x=1798618613;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
        b=TANZSQo8YTnVeoszWU1uxneoXQZwWhm7FdSj7O8hkBGjLVeB7f/C+25DTp94gHA9uK
         HIV5j8qCp4sFJ14+7a1/tIDE8p6pz+LYLgaRqAA31CYH06AvovGOcQIO247n+hvzUX1J
         Q5TjlOONNqzIX0K/C3FNyHpMM9EK6HOVC3P8JQ+/ZOmkSAVUGVYZ2+K/G7I1bHMeY14a
         w7hDineeHsTO9G9HdZcL4siC53AfNSEmfgk/hFuTPSc9w3zVt34mhlIy/0U1YijBUnm2
         vCYXOkCRB2I5SkGl8MCjgOf/QmQhGwcwVHMsrkt4dcsdUZZ6lXkCE6JHMTqp7GTWBoI3
         B/HQ==
X-Forwarded-Encrypted: i=1; AL+hErGCNJGHLufapJ6ga/KPjPYRYN5wzi8S97Y90Zy7xabwnYwQtmKNPPSmScneC11mpP1ZZQ/LbIRnl1PEInbA@vger.kernel.org
X-Gm-Message-State: AB4q+uH2zX3ilwjOH6pqP07Q3fge2yStfADRpsK3xIbKQuTD2SPb3U9j
	XXlEvPgWT6NlYBbK5oNK6ls/DnGtKZ4bZBEjvDwoLWuSIMFSFKnohAjd
X-Gm-Gg: AZFdTZfQTAQYpYQTTcNthg2RCSHb8cvC73gc5zAIZc7rYjd9znln/Ya+JOSJNwZL+C8
	P0s9kBs1IGZliIyv0pFqyEux3VeHVPGtlg+o62kGHzAHCTKAbM9NIgOci4EeoQ30/voclqTFqn7
	OX8/5zoUMEn887vOJ4U+g2Jdmar5Z8FVUp8GBpgxVEMmHZTvk/m0jdMWfqtjQ6PFk5jKrUP6L6M
	mVC2cNq7AGNPBQF3shoJDXzTVeQ2OtDMEguZhQbu57HCn7zbjRgg4UpHfV7cepRn5PTLtzRuPf6
	BinW6Imvn1QkZthQt83trXeBuSeK6vj403QtNBUmqazxgLCdJaOOs5TYRai3EouG1qaq7Q5t7P7
	4kBGoqGP2LdH+b3Bg1uf88yZuWcay+WfE4BibtGRk8ncJzman48KlGIvUgzqUmEUt64al8GIQC6
	eDa2TqK+nnEA/Cjzg0eVipoe4Jp5LX9Lju5FQPcjf6Ea4UDkBQ6uJC6bCweAyC1t0t5GmGjeaT9
	vu9KuVIrzCGQosyMvTQeJQmAzop77APKbXpbKnj1RA4EN7qfeodvFz45T5cs5dhL86fSEwl2Fps
	QQ61iZrq9lgBsVKnqH48iDtn8QdU672H7wNqPjv7p53ZZZjLAPd4xCK6HdH0medv3lUCVrb8Oie
	QSDZa1uVINqz6zCJ5jkYA0xfJ7DzhCVq7GdPVjLFbTp+cK5UOAwI/aTI3OMRcstFX2sJlFd/ak9
	DWDpwSs2vO5fltj9H/Kz0AZJTU59PD5cncFV29Q2n4jn2Cf5MJy14LcBifb5qWDbE3Yg==
X-Received: by 2002:a05:6000:3cf:b0:4f1:497b:82f7 with SMTP id ffacd0b85a97d-4f1497b87admr621279f8f.33.1798013813085;
        Wed, 23 Dec 2026 00:16:53 -0800 (PST)
Received: from [127.0.1.1] ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm31498746f8f.53.2026.12.23.00.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:52 -0800 (PST)
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] Add OPLUS OTG VBUS quirk support
Date: Wed, 23 Dec 2026 09:16:52 +0100
Message-ID: <179801381206.356402.17576132083309258900@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Rebased on linux-next next-20261221.

Changes in v4:
 - Resend the unmodified series via SMTP: the v3 patches arrived with
   their long lines hard-wrapped and did not apply. No code changes
   from v3.

Changes in v3:
 - Resend the whole series after v2 patch 1/2 arrived with its
   "diff --git" line wrapped and patch 2/2 never reached the list.
   No code changes from v2.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - The driver patch applies and compiles against next-20261221
   (qcom_battmgr.o built with clang 23.1.5); the binding passed checkpatch.
 - The compatible-based logic was tested on a OnePlus 11 (SM8550, salami)
   with mainline 7.3.0-rc5. Boot log: "OPLUS OTG quirk enabled
   (compatible)", "OPLUS OTG AP enable sent", "OPLUS OTG VBUS replay 0
   sent".
 - Plugging an OTG adapter with a USB mass storage device: "OPLUS OTG
   VBUS enable sent", the port switches to host mode and xHCI enumerates
   the device (058f:6387, usb-storage, sdg). Unplugging it sends "OPLUS
   OTG VBUS disable sent" and the USB gadget comes back.
 - No screenshot is attached; the dmesg excerpts above are the proof.

This series was prepared with the help of an AI coding assistant; the
submitter reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
 drivers/power/supply/qcom_battmgr.c           | 80 +++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.56.1
