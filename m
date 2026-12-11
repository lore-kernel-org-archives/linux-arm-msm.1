Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972580;
	b=TZPS1BHT4fmnFvh5vz335u6aH0CN9wRdC2hbo83WN5rpf4FgYnvbgmJg9l2hJqAsGi22
	 6F7pKOBzhgkqGBZMB+vQV7+6Pg7euMrkEeXXbqBHl27Belk7Q0iFIuI0k6s0l9d/hEKzH
	 11jPyRz5fyD3v/PUXy7aCWAq1P2OYXzoAOq5JqozimHQVvc6sANB2QauQYdTOGY8wOCAA
	 9igKXPyP6PAmvAxm4uQkLDFiGNP93l/FKy4G7kl41ffpkXjC95ekyZSvXlMJKFu5iJbs9
	 ad6bWP5LhkjLXatASBaylPfhYuKi7BN+Ag69TyHp4rGpneITESdu3oaYtk3bvkUxVSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972580;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t0wTNoC9hfWSGX2LI4HI7BimQO0y4gHy/2Oz6YYogkA=;
	b=LvpI4meGA3CFSOxhKFY5hoqZ7y5gD8DWNzefV5Q02BFyJE9rq3DXN586+3BvW8ju/pua
	 iQTgtB/b595ogzkrjcgLEWgLvFYgqhjpDmtsYdjjvaKt3gWP7u5RgOoEZbkFgvg31qyhe
	 ZrcZz6uGB7/F52Z1oFvzsVH+v4FSKl5CmqpO7tZhrbawp/Ije0LQjgVYTCcOkDbAgsELE
	 Jwad8loi6+CEtxMNI82NEqBSbj8TMeEKitNke9lkc4fnuhohuNpxoUpGyFrcsXUAhZ0MG
	 3FY5DrIG0BA+Jwrhpct6wk/+MpSMxGvKk+AEBH9OtwD63qn+Dg/9njgjBVR/1INkA3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=softbase.tech;
	spf=pass smtp.mailfrom=softbase.tech;
	dkim=pass header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=Z2KGqwnj;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E95C606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E95C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=softbase.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=softbase.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=Z2KGqwnj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
	s=protonmail; t=1796972568; x=1797231768;
	bh=t0wTNoC9hfWSGX2LI4HI7BimQO0y4gHy/2Oz6YYogkA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Z2KGqwnjpAtjeOT3jI/uV6rP70iWOrunw2qL8bxB2Xgo96hFjuLP6hgKCVNDajxAY
	 Emt594jXd79lnv+fMC7Mpw35x3w3zWejYRu/IFq28Z2m0QpQNzgvRFTTFeAQb+bzS6
	 yowSC8Px7Ayab4uP+TmxaNGWd4BYTUSg6PiaxL0h3f8fmdUs+nXsodHXFjvt0umDwp
	 fW66AaQJnVBDTAuoVVUvZ0k0tA5cMhnAJloNhZXlHCZhm9L7iNIuhE2JFZm4af4kI2
	 3CbXPTBh+AlEfH6fmQulD8NsQwLbq87Hoo+u+z8YWugM8mrP7ZFyOrKWN6Mx1bvytd
	 lQWN4s+SGaNhw==
X-Pm-Submission-Id: 4jm0rZ05GYz2SchG
From: "Beat M. Liechti" <beat@softbase.tech>
To: Zhongyuan Zhang <zhongyuan026@gmail.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management changes
Date: Fri, 11 Dec 2026 08:02:34 +0100
Message-ID: <20261211070234.15862-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211065643.14520-1-beat@softbase.tech>
References: <20261211065643.14520-1-beat@softbase.tech>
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

Hi Zhongyuan,

thank you for testing v2, and for confirming the bug on SM8550 with
KWin.

Patch 2 is unchanged apart from its commit message, so I carried over
your Tested-by there. Patch 1 changed: following Dmitry's review, a
modeset is now only required when CTM or GAMMA_LUT gets enabled on a
CRTC that had neither, no longer when they are disabled. I therefore
dropped your Tested-by from patch 1.

As you offered, could you repeat your tests on this v3, especially the
first login after boot and Night Light off/on? If all is well, please
reply to this cover letter with your Tested-by.

Thanks,
Beat
