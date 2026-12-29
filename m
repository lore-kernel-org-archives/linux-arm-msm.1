Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546051;
	b=1j+MdTc6oxE6NQdRYRD2gxxINTPL1P1rlMOuf9ZDmv0BSgTZRhd2wY659KYWcpjEJuQr
	 PY104QgPOitJ2d2zOr5xuYYHx9N40UacAio8QoqHux1WBzqJEX70eSr8ymLnPRhg3CzGW
	 yE5GT4DGZe+qlO6/RrwgPXRrngGsHynCQG8grHPdvsXYoT7ka/enRhhCnuaoOz2ibwNcr
	 /m+cYWdbnHLRrJrlIC9NkPtjK7DufB5pEvgHoBd1lOOnFFH+7PDq5ZmrsUg0RoqPu7APg
	 AxMZMy1SNjVl/VoxCiZIdWMe/akoX7aiVOZshgy2kyCtFyI8+C6t7zNgGlHHxUfYA4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
	b=Yil0WVnDbofShI4G+j/tPD6DljSKGq5g/mySCQsGrvqT6XBHI5bCRuViNeDkn52fQxfy
	 USBNZDcIh7IWXjKKzGfbjSRR+RsC51/SN2NsFm9ignhIpfo4n1yeglAeIcm73Ztw7CuNB
	 Li0c8yZvIfb8I7dNFrEkYVx/I7rjnCsja6eBNuW/iuzlXC/2Tx3vM4v8ZY9wBMw48GdLo
	 nnFYoGKgqLU2pkvaOuXJtWrD4vFctCX/yRnqc+cPSgC/sB354qv73bOf+fkZuC+ngH8kK
	 uvSSUPTeWE+inprRgQveTC+Kv/lbmuQe5kAi3tpua9PHTm/EjJuKTBbM7+dGNPc7DJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348EA606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 348EA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2446313eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546050; x=1799150850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=joZWF+EJE+gSE2bbEpRc7h2BAYMCVQrehHkJUFk0nEtt+Q3uUWIisadniMt3MtFol5
         nxAi6WIUyLAhc6H28ubxr/wXiROb+T1RxOYFn56P4mrZlljeV8lnCtvxzaNX0TPQGJM6
         LvTjsnYx9E6EunYReuQ9hBbooWXvi6oAHawwMheO6mlZs2iABjS3I9Ji/BN/7KyeNJJ8
         DXnfkz/HFsCdUB+a5/fpsxCbahU/iq5OIvOWNW7bMSv9m/fnR1MUrcjqUKyNLHFP1YOJ
         nNi/8Oa+RfTwdlQE+fKqzs9ftiGHT7OwNiB/drfjJ1RgHAM2/LP4Y1/iZPtqLfAcgwbz
         DHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546050; x=1799150850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=cP0Yyi+606QQfSWG2IfXXabGn35l6rtYMqXB9R9oPlb8l5hLdY1mXAT6J3t866SdGW
         +1D20fle5ZkX28OyAi8vW0D/jaJESzzuN9FbhJS8P/IQbfZbBzjigDMvSR4zdUVCo0pH
         SzRyJM3xipkhs8qmf/5ng7JYaEOvIRpn7u9i5DgevaIEF6yKLVm65fH/E3xhIHKoK1I8
         kjPNGtQMhzA5UBhX4/8zMGcp2YQbHwFc7Ij0Uq0FObvY/2D1tz+mGWA+zxWI8j9ekcbK
         YPb1b8qkyG12QmFjp6uZqIMOYnwRNSbCUJtDwUp78tzTWMWQyMBJrWlAto4DHWl7d9qm
         RJ8w==
X-Forwarded-Encrypted: i=1; AL+hErEaEHHyxlBVntTGUKTGLNXSTH504+dppj5LoWASxBPSUZhZ5FtFsu+MnyJ6qNB+esA4poyADI3ThjQIsfh6@vger.kernel.org
X-Gm-Message-State: AB4q+uEmz2WJBAISgCyGO6G4P4uEfDgyQXOgWvkQoIZ50mZK9TnkHkpo
	ky0PvCcefBzww3JJIgnxpdT5VuLbsibuw7htUiuBpV++GHyNK0lRFPaw
X-Gm-Gg: AZFdTZe8LnuIg9t/KXPgctL1XDcKT+59JrURBf6T4FfK02E1OAbqbI1EBH/IwMCfqkS
	TgqxRu/0KrquIhiPQuvX3INyYQWNtIiJN+vUadFX4UARX3VdMnHXqy+cIl9BRLzVzJlDtGMO7yr
	w5BYMa/QspXQApsk1oypvqZptbZkOSavp0pVwLSEwg1oTY6tiuu5aw5tInbfuHplYnKifgaleXW
	01qxVTM/z8/h6omy7eaohFzJ8/3CgUbpdwXryMWT4F0J5Yj4iO/M3D3e8TXHdZ6jaxy2kcEEChu
	NobLsu/55kJyeJXhf31N+ijuYYhTaHbwTfKM8iBjrRULM2Pt8wgFs/23Jm5xFMIn7UKV3ve980H
	wTm5kG1yymDJi+GP4jNQA1IJp9gRPoQDnOfZy4b3zE/lNT8dVse953Anp4dr1CL9QiBJ5p43FrB
	Y9Hq8YzQMWDYwJh00n7LRSrz8tUSkB6/tyHckQJ3apvsI6CvgHzM91JtPwkATHPEPO4wTHUlUjs
	W/S153DcL6MUjZ0xECCmvqyzdnHW6R8eGdS5s3Qu0JFGJPR8rJbUz3u3ZtwoV2ibb9cAEpnFkOp
	km0tqx8U+RLXDCKHqy243VcNFxObIkLhm7mSNgO73rcugoH6q7xbYQILorQopymMPZpA1c69TZ/
	3onqFZ/SRRn3nefdwcApiMxn1by9oahxaupuL9TeY604wbGyhgal0TafYGyN/5BsMUZxkw1/Lgd
	zw/CCdp1BVVC0Wsqz6wpnUJ8QUQY0DMwR7a9mYdMaD+KRdv4RvKmSGUEwckWbHRUS53rSMHEC8A
	ER4qMQg0/g1hLdkPr1g6z3UbAlhVe8z//dk75i8N5LoUDIhu97vx3oWdJw1aES/BkkMpxttykpu
	xEYTyqvZmsZ1HEnRRQ==
X-Received: by 2002:a05:693c:a78d:10b0:386:6685:1492 with SMTP id 5a478bee46e88-38ad4b009d1mr25241973eec.12.1798546050240;
        Tue, 29 Dec 2026 04:07:30 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm62599126eec.28.2026.12.29.04.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:07:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	devicetree@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: monaco-arduino-monza: Add QCA2066 M.2 WiFi/BT support
Date: Tue, 29 Dec 2026 04:07:27 -0800
Message-ID: <20261229120727.1510528-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
References: <20261123-monza-wireless-v9-0-450d7d764aea@oss.qualcomm.com> <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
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

On Mon, Nov 23, 2026, Loic Poulain wrote:
> Add support for the QCA2066 (QCNFA765) WiFi/Bluetooth module on the
> Arduino VENTUNO Q board.

I tested this patch on an Arduino VENTUNO Q with qcom-next-7.4-rc4-20261213.

Without it the Wi-Fi card does not show up on the PCIe bus. With it
ath11k_pci probes, wlan0 comes up and a scan finds networks. Bluetooth
still works as well, hci0 is set up after the firmware download.

I only applied 8/8. The hci_qca patches (1, 2, 4, 5 and 6) do not apply to
that tree, so they are not covered by this test.

Tested-by: Khem Raj <khem.raj@oss.qualcomm.com>
