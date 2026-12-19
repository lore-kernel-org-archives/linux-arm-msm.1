Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719569;
	b=ptvTixirhe4ymwuDkAvRYugHqvjeJSc22Z1+JhSdetnDtvt7xd26jrHGX5mIZlr/nVpq
	 Dqe5ntbfGrGNLyqI+hCJLM7u8ogby5uUBILh3NyJUpEi7VY5te9mKmdYuMiOqu4//wACG
	 IsuxPEDm+b0p0ZgFsJMu/QITAvJeqj8iodyUIOBCiiUnSqTt8/vlolDs7PbpLGJIjdUbb
	 HxY1Nb7fAhfxsqtQvzdwY9p+c6eVfWuuqp7kKwlj1FZtp2r1YieOhySh9KMy31oLH92qK
	 OKhBdjMIQ6+enoO0SLcNKQ7M+E1ohQIGVwyf0ZNp+uYx5hToUVYQrHrAgLUHh1xfbZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t81KjCZPppuYfbEypdRxFTsf2N7b1xx7hNSKq9vcjXk=;
	b=z78cK5b0gttzMQsp6CUsoWO5b/o8NpHZMBXtHW82X3tixGQM+xtWug7N8/rOnO4x3BWk
	 NYdF86mjfyzI+kvHylhSQNjEMSpoLMvUKbwH47hEsdpTUWiBMhKun4T1bmay3DdS0TWPL
	 3KuPsE0YHtseUmZnliTrdQUHp1wA/9w6F+hauURHZpgrbIbfv3esXSj62ObntEnB5o3+/
	 AGqgNNAxcEkSaIL19k62Plb2m0QIdtoEdhOZwn1PJWBjNc716CFP9me5ME/b60L6I5xFA
	 q8qPMsTf+RVCihr1VXNsLa5aXU4TbICI8SawVOcpABIB/Aqo6PbKfH2RUvV3BYu+ehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5QY6jHh;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78683606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 22:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78683606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5QY6jHh
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4069504c88.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 14:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719568; x=1798324368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t81KjCZPppuYfbEypdRxFTsf2N7b1xx7hNSKq9vcjXk=;
        b=H5QY6jHhPQJtl1E3Q3fgT3UrVavIHPvw7JYkR3hx8f1MpqWUNaagVXHBxtsegpYjfO
         RG47ejoRWPz2xbxja9zO8Nut3Y91xhFmUkijSy+0DmXjIowhpKgRqtlcRUBwIjP/xePy
         owZtRFcerEfMMjoW/xBw83Nvyoi/J+jcxj5zpYxwTD2uhlHyKAcpNl/7n8o7rtGUXHvd
         ZR/B+GxFxzwaKwmqiXJy/WFU282VflA+4DAPE2rpx/nXy3gZ4cx5ycbsIxs3F3fhwNIS
         OvomBmZEl66y1LJDTzPIkzh2btfIflQp7iQ4A4PqIx9n21dMF0mSk4NmP0cBXB1qGqKI
         ppPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719568; x=1798324368;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t81KjCZPppuYfbEypdRxFTsf2N7b1xx7hNSKq9vcjXk=;
        b=SD+I/F9AsZG8wjbtpr9TY00evjVF3BbM5wq9eUJKlEyzWLhozvsu4JBXAyfU1pU1jg
         lgiRDzf7kFr1SgXUJOIiKB4/99jZnNWaSScEeHyEYXV+Ahi1OQ79T6fAyfzGNAtmpPPX
         bhvIFTTltlmQvwfRkT9n75V6EbYQxVoUxJdqbn+ikfVJpPoBd81AB0/nqr4w2l6k1HqM
         f0nqLP0p66ZqbRSbrE6Ze0n09jkcWrb0cpV9gbkoG6ge+S9y2UT14CiwIPfjk30YhK24
         X2iMqJudGbEKtQXmXfp8mmTKenHhenm2qdTIZektG8wACGP7Y0NF+iYaeJE9Z9D2RiIu
         NfUw==
X-Forwarded-Encrypted: i=1; AL+hErEjCi+Chcs5ujJ0H2/Deq0YnwfEa3IpLdkPLxn/3eNSsKim4hJIDgOMbcfRXQhJk+qZ6xBj04yVbzXVod6J@vger.kernel.org
X-Gm-Message-State: AB4q+uEqY3/42E2n5ZmZnM0cte9LaiK8Gr9+t24FmDsJlYjgaGPOyk5d
	rL41VvDHs2PmMeGKYeSsqtDzE+DKrVRFQpJWxgktCyeGkFOChd6f8BOW
X-Gm-Gg: AZFdTZeGOe6X7m6wGA+tM7QabcahJ6VecDSDIDni/MQ4o45H3+mTC3bWGvGPAcHYBkM
	OG6RI9cSq7CGzomqAi7OJKbbryXI6rnE/+DcypYf7Vk7En7bA10f6BCIlpaEwADHJ8FASaSWgmr
	x2O+/HktUNeaBhexKpJvnV5PE4Rj2n19z+Km/iqCE670TJ7eys15ogtgS7Hl6uj+n1UuizP82Du
	0iL+eD2GIL6SRsz7yXfIH5Yw5i8SA5idiDTGgMy++9pjfdHf4fIrGl8HqqgmaaO7HyHrd2TO1FO
	i1twouvs1Y3zlubSLNjabECUw8bwWUE1fgi5hrrdDlH96arGEaN7/sL7Lekzdb96csq7kWGs+zN
	6DNQiNvcIA9L3aq+xmxdvYVkfGPsh2bThARNx9PTzS1iZiJd0k5Wza71Xj7ktQ0CIGMFlvH3yUZ
	4sErLy3c3/PRlOtFa0gu/aBe4ExouyBP3FHeIHLXE8KMg/t0o3rXn7f5BTHPe4S43lJ6mXphorw
	2oNT0U9IqtJU2qEqVcc88JDH8HxN+Y4WUalgID+Zb+j4ycH3n9A1uoEKCpqlrCJaryrtv13yZ/N
	eFGr1bb2mG0wlQ1FYmnI09MnZl9EYTumkgmMDvamBshmZTK4lg==
X-Received: by 2002:a05:701b:2714:b0:1b6:2e5c:5464 with SMTP id a92af1059eb24-1c14fa29c5cmr3316435c88.18.1797719567477;
        Sat, 19 Dec 2026 14:32:47 -0800 (PST)
Received: from liu-logos ([2400:2200:9e1:4098:a78:170c:5621:873])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm9613844c88.1.2026.12.19.14.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:32:47 -0800 (PST)
From: takanashi-tetsuya <isenasakujp@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: takanashi-tetsuya <isenasakujp@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] arm64: dts: qcom: Enable UFS, Adreno and Iris on Xperia 1 V
Date: Sun, 20 Dec 2026 07:32:32 +0900
Message-ID: <20261219223238.1640076-1-isenasakujp@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This series enables internal storage, GPU rendering and video coding on
the SM8550 Sony Xperia 1 V (pdx234). Each change uses existing bindings
and can be applied independently. The GPU and Iris need firmware from
the device. No firmware is included.

The reference device is an XQ-DQ72 running Sony 67.2.A.3.178 firmware.
The supply assignments and the HS-G4 limit were checked against its
Android device tree. Earlier downstream builds with these nodes booted
from UFS, ran Turnip on the Adreno 740 and exercised H.264, HEVC and
AV1 decoding and H.264 encoding. VP9 returned an extra empty buffer on
startup in those tests. A downstream driver workaround is out of scope.

The series itself was built against qcom/arm64-for-7.5 with arm64
defconfig, W=1 and CHECK_DTBS=y for this board. Existing DSI and
PM8550B Type-C/VBUS diagnostics were unchanged at each step. The
resulting upstream DTB has not been booted on the phone.

OpenAI Codex helped extract these nodes from the downstream port,
compare the compiled DTB against the original board and the device
snapshot, and prepare the patch descriptions and this cover letter.

takanashi-tetsuya (3):
  arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable UFS
  arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable the GPU
  arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable Iris

 .../qcom/sm8550-sony-xperia-yodo-pdx234.dts   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)


base-commit: 457855803966543b2fa0d6407e87df50820ec572
