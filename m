Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911222;
	b=dBp0A0YTelmK8rccZq1qN7FUXtlWMGxKAACWdZyDlWB3cJm2mLb2xuTFKi3p+k5lyBSN
	 qdX6fwfyjrwxO/vFQFdLDND6Euc1I7zQJTT/3pfU7fARXVAf7nVdVr1PeLyBwmRdkx/AB
	 Wtut/a2H02HKQWMsIcRpK9xvPhIyZJ7b00fduIKECXkb+6Xq1gWQ8ikey8JVPEAAu1an5
	 n8S9s2UybjGdavw8j6/NxuXnc2tGlUqYEAUn7UmhCpY5sOXLCMBgrK6GTEn6scmcA+2+1
	 FQBR6S85Cv1fycVvCT0x4m98Vt5G6lyDAR4O0KGPWU5gx5buiCX0ar7t/I8j9pORAXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Fyfl+lvcLRgEE5A9gioiquUcddt6WAtTi5JU0KyZPs=;
	b=2A/hk9kSgHJ6yHE5UXPlxjjqYreT21zitcPOwHhTwra7WvaTLwOxJoCadA3GVMgvpahk
	 FacTQcYwvt/UNv1HXxNIUZvQeddsCnNrT684gT7dmtQZ83+d+Y2fnGEvuqhniu1m+jAAq
	 1E3ZjzyjWCGkWcYax5Pr/77e/sfUtf9YSCBqWlIGMA+e09V5SLeq5YSet4fWVhkcBTU/1
	 w1f8f5fKsd5COxy1Y8KqMJ8m51iUcPHcneEI2SMH2THgMMbWbt0Pzr4sFy86GRK3Qrhv9
	 95wVU9vyYR8FP1VeqGhE45RRIUbdQ/tNm0ZhO+vCo536BgZ+siaSAOcqNyAOZ9n+9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkTefZ9t;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4720D606A33E
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4720D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vkTefZ9t
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so117971405e9.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911220; x=1796516020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Fyfl+lvcLRgEE5A9gioiquUcddt6WAtTi5JU0KyZPs=;
        b=vkTefZ9tQkiOyUDTAj034MJdYzn6y2PhlQADWrOBXcBFVY7s+1J/oBAHU4EKFR5a3C
         nB1vYIyNNO7uIcPEU0i3U33D2y2rOmIESXk5gHRik8AED9hwMKmfPxAUv1RSMA/wd99x
         DAXL3EpeXdlEAIKLmStWC/EMH1DicPQxb1cTYsjKH5BNNWKBfnR0rNuHZwwJnkezVOib
         sPUfJzeDa8EGEq6jAEuD4uFGrzmZSsllpffpx1G41WZvNMH+aJCNGZfLxZ11Ksoexw+A
         ypYwQAiA5OYI2tEDh2AZb+SWcwQw0di9McOyu6DeBo0saMJQUWCNJ5PnJYTm4tA/PkbL
         0IEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911220; x=1796516020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Fyfl+lvcLRgEE5A9gioiquUcddt6WAtTi5JU0KyZPs=;
        b=y2BP8cTNgXPhJ9MKeLlbarBlQXXL6IQczrOmakUbHGuDZtzznEtvPut3kDzNBDxFR8
         o74gEWVCdhwO0hpQYCVi5z8oCfGJOS3n/vXByoXGZ5rf1ecf4MhRGizpqrvRBlZDyHkd
         E2HblHxCYXVQAdmTtl8ZxgYjO8y0bHMIsizyHGm/Z7NDjTDNpHMNoibF46lF9T2kNiON
         +zw0mqJr8ZEatNUJpLwugmY35zMeX8eTkVbkS4JwhCzG3C4l7Xel3RtGghttwCGYNz8a
         5NaRbovH/An9AQoQCeyVIfnwVkkmY4e/9n2nPjWSobrERJwc5yQ3VHjK/4n3Wj2Kn01d
         zeHg==
X-Forwarded-Encrypted: i=1; AL+hErHhYlroj0SRP5r4vF6uiqM6vJvL6/nWvJPCyq/6hgaG0KcYc9IBT8noSA7FlawawliRk3/OsqnKHtbTkwX/@vger.kernel.org
X-Gm-Message-State: APuU4Z94q4eIdppY1oQbQwEl/MYcfqVSwSuoR5fGV9TTxhhX+Hs+CWgE
	+aq+6Of6qNO4hLuPqf56cSZCcbKEmnz3NN0oazQUjDJLU0+v44APO1Rn
X-Gm-Gg: AZFdTZdNa9EFe9X/y7nFs2I625f5h+cFUfAJshHjdBDaHXEYS6JIkhVzCMRyemJfK1F
	tFnAWdBNtt/xs7OaJUT1cvwbaMq0/7eO/v/p6kL/VEI/HaI6HUipe3LcFwD/rT5EJ+uoydx+gL2
	fX70qkJzr21znT/BccHUxQIrx2Pz2n6DtS01GsZnCkV37TYBqv1VVEMrAGzqZY4Semm+yjjo8Vc
	q30JGGodE58GsX2sAq+cHyNMrinS3lNGn7hTnytUkWOKH0tKdSYl7WIJVrz8F4wvznWVUfhu5oU
	U0SqtCcW251pJ1QdWglFRm8jVgKvr6CfL9ChXpbSlFozvYxAHy0oHU1DRMX+x23qISdzAE35WuH
	1R220UTNIZEKkpsbYjot/aPnhrq3d7fWG3zZ3Y14yYQgGBuAUUNRopIDBrnYYKPaIfWpPWyEpw7
	swUsTs3CF+SZq/f0YMsQ7PUUHc4DqDDFD5bzpfNezFIjbt841/9GeCk5fZFVKljOu9M3EOz1tcb
	G8fq3S0wjXd6HCNGrHMiK2M6F5gQhfFSrNOwW1uIWwc6TvUEE2y/KTgLaXMNh5h2dbB61XQCUsk
	U3WTx5sas6U4dal95bKIRvAHxBxd0cDpzarYL1KW/h1x4nfeSy5sXbMDq7/hVrsihPxaHymBiZL
	t/pRo6bTyLnbRg4KKhk8V
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr571920585e9.10.1795911220554;
        Sat, 28 Nov 2026 16:13:40 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:39 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 1/3] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for MICBIAS1
Date: Sun, 29 Nov 2026 03:13:32 +0300
Message-ID: <20261129001334.988276-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001334.988276-1-vlwwwwww@gmail.com>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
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

The Samsung Galaxy A3 (2015) uses an external bypass capacitor on
MICBIAS1 (matching the downstream vendor devicetree). Without
qcom,micbias1-ext-cap, MICBIAS1 noise drowns out AMIC1/AMIC3 capture
(noise floor ~1850 vs ~55 with the property enabled, tested on
SM-A300F).

Enable qcom,micbias1-ext-cap on &pm8916_codec.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
index 906d31f1e..7c889ab7b 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
@@ -109,6 +109,10 @@
 	remote-endpoint = <&panel_in>;
 };
 
+&pm8916_codec {
+	qcom,micbias1-ext-cap;
+};
+
 &touchkey {
 	vcc-supply = <&reg_touch_key>;
 	vdd-supply = <&reg_key_led>;
-- 
2.43.0

