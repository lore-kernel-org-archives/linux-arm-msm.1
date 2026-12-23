Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026578;
	b=HgyLtkeCFuTfy34rVUZXqNgSGxceooFRcGe/Gkd5DBymXM8N+vFPQCpy/qjdzdkrEWkR
	 GaDtzQV9uClfwwnUe5hVEs8TQ5yYSKcNYqhisczPQL6/ny0nKPuvz5MtBsey/22eJA3pL
	 mcckVEHiiEuoCWSN7uDtW49aLSqkrhGjV5Y+sCkyZE3uu5jHuk4dXy6y6bi9wzZZEY8dX
	 fYOcEKWFPLgi6iMg4mkSlM4E7++hjHvPcRa1QVvIWjnRbYTtmX2mZvJcsrgQnV1T1eLwG
	 jvk22leJbxzojTvOgA6bRGUNbIqhnNMY7KjLVwi/Kjrhece37YPerShewCkCGzT/PVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
	b=mbLyh6ZdvrtYflFJBlnm/D0cKsWWdkpR9VW9VCPK3uGgEpqu0XlPmskxf9JZWNHP3Jaw
	 keKJ6TZXXDfAxV9Oop9NF6QU85f0lykv907iqxySM4di+lYQO6pMUIGXUB04vVi65Qsdj
	 urwq/Kb/WvdzVBEf9Z0RbzUM1Alf9BvQ+6bpTZ0laIUKzOhAPupDB+xW3FYcoojVSP15O
	 7CFImGawkmcYs8zBZEpcSKREf2sbOA+jERMVlD72WlbFSfdzRIFcFtuDM+ij2SmS57q3c
	 tdroIL/CJzxK+RV7H55e9kzsUIXvWP5Rgblog3vCcD433hjizB3db+5Oh5SQuOCrcYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebe5OjzM;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1F2606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1F2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ebe5OjzM
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso941285f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026576; x=1798631376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
        b=Ebe5OjzMr8w/GQPyqOMteYB27Ii2i32ATA+07smSHMbCPQ7NRLKZbzi1SUOUJW1GAL
         unAZRl5DAmR6eCpCds5iB3CB7EdYmzmoVU9HY7G05ClEh9ybViZw+mshbqyoR+zepUbv
         EcIQgDp8PiAk2bfqA7Fu82nHbU+sta3J9nSXhh7nHdIHqyABwKQG1iAadKSPFezOsoGk
         lpKve9ILsr6/Vu6a6du2X9PsppnQIDZ5EgZaO5e9X69sngcvXjPjq9eIh0uGatO1h3ni
         moKOxjD17lUWNc+3gmdfAl+MUZcxaUb6AQpY1UbyW4FOB3+dzHpspz0UyawqK29iotTC
         D+hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026576; x=1798631376;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45L8urarhbEXr1YeQ5h/moT9/079GFo6ZUjzJ4VqZN0=;
        b=kUFedYu53ST+II9+A+L/njcylWhpXREBdYRKaHWb1omIeWwZr01bUOOjQFi9P9vKZj
         p2VzNhe+F35lb9cP7ydFsxekkRBi6B2CjuZJwkKeOQAfved4LGd8BAxmWfZ/WMgmj8f0
         7MuWTsMjzKBg7b1CLKbZQNHbgFMHeBL7Tkyp0Ww0C7N31zW4m2l4bpVvuLDQETVTIKi5
         ZFdoGmveG6Rzyox9LIaxFFcV/s/nZA0AFwRYTWdcx8vhRxTZd2jwoezLo8DxtQSnEh1y
         aWmvM/ehRPXphpVr48UeWMxXXWqq5c/0C3gJ0EqmvknHZOuOsP/ap5HjUVIm5wrH3c7P
         V0MA==
X-Forwarded-Encrypted: i=1; AL+hErE2U8LXuojkUA9LkWouNLVXpomn6uy4PE0K5ncnsmUkKKMvV8naG02p1scQCuPfWqOIBGC96D7vOx3LBAZr@vger.kernel.org
X-Gm-Message-State: AB4q+uEcdFMnPoXSv4YbKUVt0ojR48SOMSwP3GgiyjzZ1Dlt9l+Ymh3i
	DlR/Ijw0OwhYCt5b+E3zHMeR2Jnn/qu2sax796YpSpJHU2huSOjzEVE2
X-Gm-Gg: AZFdTZc85Qoa0c1n0iZBF4gyc/qZ2IDOJ7uMkhM4u1SaACv+wtoDcDrwr5L5AIpWw3f
	E0SnJyJSlRGYOLDYVDM2YsBkRwcK0RX1tRRGrVEXmtH1cOmHEFw1UPeAIkm9/nFNNjKl6I5gLXI
	s5oEb7qhXduBSoZRYFdGOZDF8w6GrZY02D7XNeulN+zRfKfdNiTbE3vScBG9Wp2wHnP2XBVPfDL
	XkXDtfFEtWLc/YwnK3jiX/JXRdBXLXVpgfe4rlglAhrk65KfzCd8iuyHMHx0W2YBBeXU0Y6W8e5
	ThnXxtoPxliJZoY2bIijG5uQSIB6sdwfOz9zA72GpAQJFFyWsjSYkcRaNpvQ5AcIha1Tz1d63yX
	DVU7Fv2CLeFEcC6fD7zJPpfwqab/Q6A/geA+3/8Pvrt9u2ODgOUAgFttl/9SgFKJcIG2wPBaIoR
	1SSCRXaG/+7GihzacW2mWck2uSWzDlvaNeqAaGIuodk/OvdBb7stOpK/+9zb2Qsx1YmeOkO1VMz
	H069YLv/YLmr4DKm9Av/I/wWJ4HmDYZU4K8OL8BA1Y7siwPYaP8m6hPckXTxEqs6d06nr+4O4Lf
	6+x44BbXlcwXTNwFmF5z/EIM5KBn9jwOg4GyNg6Y2Ed9KLUs3xJks3ykGQ4mzdvtpmXTih2LWdV
	6skp2iZ/2R+nrqPOozVQ=
X-Received: by 2002:a05:6000:a92:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4f00af241damr7288030f8f.10.1798026576380;
        Wed, 23 Dec 2026 03:49:36 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm10881871f8f.13.2026.12.23.03.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:49:36 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingxuan Guo <gmx472@qq.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Wed, 23 Dec 2026 13:49:24 +0200
Message-ID: <cover.1798025836.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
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

The UCSI connector work and the delayed partner tasks can program the
Type-C switches, muxes and retimers. Both run on workqueues that are not
frozen, so when they are queued right before suspend they can run after
the I2C controller of such a device was suspended. Mingxuan Guo saw this
kind of access on SM8475 with an FSA4480 [1], and suggested freezable
workqueues.

- Patch 1 lets ucsi_unregister_port() finish while the workqueue is
  frozen.
- Patch 2 makes both workqueues freezable.

ucsi->work and ucsi->resume_work, and the work of the DisplayPort and
Thunderbolt altmode drivers, still run on workqueues that are not
frozen.

The series applies on top of the pmic_glink series [2], which holds back
the notifications that arrive during suspend.

Tested on OnePlus Pad 3 (SM8750, s2idle only) on a 7.4-rc6 based tree
with [2] and debug hooks that queue the work right before the devices are
suspended, 2x each:
- Connector work and partner tasks: without the series they run while
  the devices are being suspended, with it only after resume.
- Unregistering and registering the connectors at that point: without
  patch 1 (but with patch 2) it is stuck until the hook gives up after
  8 s, with it the unregister takes 12-19 ms.
- ucsi_suspend() and ucsi_resume() with connector work pending: before,
  later connector changes were ignored, now they are handled.
- Unplugging and plugging in the cable during suspend: the system woke
  up and the partner and the charger state were right.

I could not reproduce the I2C access itself; this device did not show it.
ucsi_glink does not call ucsi_suspend(), so that part only ran from the
debug hook and not on a system that uses ucsi_acpi. The runs with this
series were repeated with the code as posted; there the cable was plugged
in during suspend only once. The ones without it used an earlier version.

AI assistants (Claude and Gemini) helped with the analysis, patches and
descriptions.

[1] https://lore.kernel.org/all/tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com/
[2] https://lore.kernel.org/all/cover.1798025833.git.tvlad744@gmail.com/

Vladyslav Tymoshchuk (2):
  usb: typec: ucsi: Free the canceled partner tasks on unregister
  usb: typec: ucsi: Do not run connector work during system suspend

 drivers/usb/typec/ucsi/ucsi.c | 30 +++++++++++-------------------
 1 file changed, 11 insertions(+), 19 deletions(-)

-- 
2.43.0

