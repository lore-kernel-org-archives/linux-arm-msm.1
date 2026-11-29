Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974765;
	b=SKN/391X1aQTxQbLQXKHI5m0VnkojYCKkOgHGOkPnQ5lfRnDaFKUh8SbVDQUN8ZBo38q
	 REdnpFytlWaEePfU01na9Qo9qi+jyOvT+HqRmzcjN3la9cfv6Qnsi3nC7b8yPIxC2ZKPr
	 Bukr9KJjl98FEEu9OhrT+0pfhigGCp4KQteGWDjODI6TCdB5M5188ouezqxzdIngNDB/f
	 OfLhr094UkLZGiC0drW80Nf9BN+MmXQZF2/KwMxmAqo5DmEhnaJRgCR7YHLtX7v4jj0Ef
	 vyQ8i6odtjbS7qwLxoPpQxX/PG6bmjoif8I9zGTM/fANn/UPLAhG4LQC8+/qwzeqy4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:User-Agent;
	bh=6O60BMW28OwzmifnjLvjd0DVc+1+4CqzgM9Q+CuVIbE=;
	b=cgFQ09acvnqc9BmGokxpg+wAVoyzCKuCO/d8bUokUY23nJMQFhVoR1gbxAm2ia/iBQLx
	 K1SeIYbnCIs0zMZOYJxr8qWDd1QafJoAXKbVt5pAW+cakUd1Zg3sWjgygrdCqCSAOxJnh
	 aWmwLsBD0LaTuyQRb93aALm7Zsjw+MP1ol79TXWDSOugM3yZ65yKhu4Wwooms5nHXtuBJ
	 lLmmWM2PceEJ/a0ed3x17pd7vg+cUo1ODHTA29d3I+chQe9OZohXAE4I9/WJeE+xLXxdP
	 vwOTz655LvflfkEnVO4nu8/GKg0IhIh5md1rL1OrjBu3DrEi2Qm1alu9AlKm1bzPzpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcEKFlPz;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0F3606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 17:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0F3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZcEKFlPz
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so665314eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 09:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795974764; x=1796579564; darn=vger.kernel.org;
        h=user-agent:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6O60BMW28OwzmifnjLvjd0DVc+1+4CqzgM9Q+CuVIbE=;
        b=ZcEKFlPzeoxOqNujvZl4DkNTv6OPE4PUwU8S+ZvpT67BOIZxB4hioX3r4L06YW6Mk8
         tXhY+Id9P8XB9CBC/JpvPn9D9A9XdvH51SO6xbGdtQiQZyE9h8hXdYySVNxK967REa9s
         43ObNSrMqmqiO4Fi6N9mxWb7FfGqW/wG4aQnPiC6Tmt+5P+BMcXz4CzW/O2OyPdGr1UP
         9srAMzqu6vzY517O8cY1gjbgM27s0iiX4UJF+u8cR7XxXF2JtmioytabBZKkQkGu8oSI
         m+1PQejDlrG2KXEKC2GzjDVAbINpaZdgdwARaTmVtCBd5KyASmodAoT0Wr4YyoeZDGW6
         kYuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974764; x=1796579564;
        h=user-agent:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6O60BMW28OwzmifnjLvjd0DVc+1+4CqzgM9Q+CuVIbE=;
        b=wvh2PuQ5OmwlE6lDzZxMw5R/kmtGjCQF4MbG7sn4Ny0M9SUT/T+wyB7PmBTprJgyxR
         pJG+Vs3bTVXMIJHJuGUIdVSAtGKm+/HLEjC4m9zu61Xu1p9Iu8GHNJbFk4VI9KzdoeWD
         9fMM/4Utkwye3fsyvWocnukrYuNmU85F7C+YZc+j8ao3eID1sHUuFwU9fBsJHOMWvISG
         Gzi847eolo+HrA5l05QMPrKOtUPU9D7ijyZuJCKdQ+U0aGuclSvcjFcUsLUdvO7UdsNS
         +jcrYcUXbuc1gFvIledG63VpoEXaZqUPbEWj4CD/mQlB8FsBcvdjN8+x10GPRo/9mvAn
         PAHw==
X-Forwarded-Encrypted: i=1; AL+hErEHQlWUz8PXeEWUc3iNEzcbGe5lF+UVSCyLC2S22he9GeMOGcpgSfdjP/GGos2s+b/T9JC27m5xVggpW782@vger.kernel.org
X-Gm-Message-State: APuU4Z/33vy06Bi4Hg7gkwTkaDF5q6mtmzjmG8NzJmQSN7hZs7QX6EaN
	vlNHRjMeWwAmrbcyacDxaVEHCqMddZYkiWzRLdliv8Up3BqbDEB5YcnKZXpnEXBIO2w=
X-Gm-Gg: AZFdTZdwlVwm/7yQNybZU0OY6uSAte+vPSaI/99bk2lXEJHBdnAp89kqMCG7+tZ8VLL
	+ywVQ451rLfgGKIHN0oP/2Ov58x8/Kr05OnAa+xqTp6t7KsQWjxmDCWbjBnd7mE7i8ctWwHu53+
	y4ALUeiYGwnp+qGlAvTklQw/4xI11NAxWs2BRrvHqRDFFeoYJlpkc2N75zBzJZYbBH1w1j3GsJF
	LYAJj8PfK+s+zvP3F5X5xQ1TeNU5zi/1BLKJYdTKKKONnIdWUbTYD53T1TATFOD28QQmDAeFWZZ
	ZNPWhB55tVuRQnM2OB6voBnh0+UksTdwJCrPVVUBl1AjI8VSt4fdHhqk5ELbG86MCT4m5f8H4OP
	5fSI7aOj47xoorfn+wEYdjTepw2shsPx0XoKFJpk4g3TVDzo8kH0QTSPAx6OYXJ+aWp6sZcrhDL
	8aBzRlBlzXP8nZ7WMfvzE9WCRi0nB9UonoNlq/1rxskmUvJvRpdPg7sZY6SoqlQwBivxLDhBoGk
	iFkNg3lp9WGAJQal+78/GPNnYZfbIzFe0GuOTIHHD/MegV+5U+dm6zlEcdk2Mod9IsVFUv+tZNm
	4SEAuYOtjkx6h5QOzAkV2YPDOfkgUAblsN0UC3ti/LQkeraazEmFfo9jowLpKsNrDJRIvficO3J
	Me6mwxi7kGB1mnsq6zw==
X-Received: by 2002:a05:7300:f498:b0:386:a716:916b with SMTP id 5a478bee46e88-386a7169544mr25174331eec.31.1795974764026;
        Sun, 29 Nov 2026 09:52:44 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1fb:2697:73c:c835:c2f3:172f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm84200918eec.20.2026.11.29.09.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:52:43 -0800 (PST)
Date: Mon, 30 Nov 2026 00:52:39 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: mani@kernel.org, jeff.hugo@oss.qualcomm.com
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] bus: mhi: host: pci_generic: Enlarge the generic
 Qualcomm IP_HW0 rings to 512
Message-ID: <20261129175239.Kyoce%mhudan21@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

modem_qcom_v1_mhi_channels gives the hardware-accelerated IP_HW0 UL/DL
channels 128 ring descriptors. On a Quectel RG520N-EB (SDX6x) behind a
dual-core Cortex-A53 (IPQ5018) that is too shallow: under sustained
downlink the DL ring drains faster than mhi_net's delayed-work refill can
replenish it, the ring runs empty, and the modem's hardware DL engine then
stops for good - rx frozen, tx still flowing, link still up, and nothing
short of a modem reset recovers it. It wedged after 30-43k packets, a few
tens of MB.

Give the two channels 512 descriptors. 512 x 16-byte TRE is 8 KiB of ring
per direction, and the deeper ring absorbs the refill latency: the same
board now sustains 648 MB (450,768 rmnet packets at ~2.0k packets/s) with
no stall, no rx error and no drop, where it used to wedge an order of
magnitude earlier. The dedicated HW DL event ring (2048 entries) already
satisfies the "event ring >= 2x channel ring" rule.

512 is also what Qualcomm's own out-of-tree pcie_mhi driver uses
(NUM_MHI_IPA_IN/OUT_RING_ELEMENTS), and what two profiles in this file,
mhi_sierra_em919x and mhi_mv3x, already use for channels 100 and 101.

Note that the table is shared: mhi_qcom_sdx24_info, mhi_qcom_sdx55_info,
mhi_qcom_sdx65_info and mhi_qcom_sdx75_info all reference it, so every
generic Qualcomm modem matched to one of them gets the larger rings, not
just the RG520N-EB this was measured on. The cost is the extra 8 KiB of
coherent DMA per direction and per channel.

What has not been measured is a faster link: the testing above ran at
25-35 Mbps, and a link several times quicker could drain even a
512-descriptor ring within one worker delay.

Signed-off-by: Muhammad Huda Nugroho <mhudan21@gmail.com>
---
 drivers/bus/mhi/host/pci_generic.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index ca9ef4a..9635ab0 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -328,8 +328,8 @@ static const struct mhi_channel_config modem_qcom_v1_mhi_channels[] = {
 	MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
 	MHI_CHANNEL_CONFIG_UL(46, "IP_SW0", 64, 2),
 	MHI_CHANNEL_CONFIG_DL(47, "IP_SW0", 64, 3),
-	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 4),
-	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 5),
+	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 512, 4),
+	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 512, 5),
 };
 
 static struct mhi_event_config modem_qcom_v1_mhi_events[] = {
-- 
2.55.0

