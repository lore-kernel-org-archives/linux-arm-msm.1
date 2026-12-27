Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377078;
	b=i6rWksKgsfyiS4A0QMfXp9hJOXQQ3Ph1egQSA5swWTmH0GQmB8nHgL69IN/AXGZIzBbb
	 +wK9qJMwIlpt4S7fdCT9canxIFCueLwUcOUyywvf4K8TPydX6EmX8H+T6sgjaIzibqHGx
	 27bhKJEiDUB3sq8Vp63xKV51nwkgJfh5yHZCOV1PM2OTTmYzjqmcepUQCL/NedNdg1elV
	 vvqWN59dSL67C55hnXOQ4qXLKczOgpQelAKkSu9+pkiLex0HFB/bhVmpwc97XUA9vzoXx
	 e1xS53kecezuCg4eyabLSns+/Hs5Oo2fVMQqs1SW2ePIORnKuFmQN13qHhYsxKzv7+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iBXrBJvb8eCzk4krhfVFeto2wTx42JpbOfzb5ALyoTM=;
	b=EqW7TBSo0iFHdzqU3o+UpY13RBnOipYrVdD2UyXMV8xX108e14P1bAFYmef92s9wev0X
	 1KAqrD8e5FGT/w04qL4WQ2QhkT7NvFf3VWUsMda/+4uTgQmmgLkOEa2ap3Arfgxg2XbKo
	 +jq7QcKInAvRstqf3RvbD8RZOQ96+6oDYlGpXE9o0Ar+GonT7/wNcSryi/FLrkBUphzKH
	 cAFOhnXwgh8fWeF4PYYy6e0tSkrE79lL7uGfBL7vToURpTjGPTblPEC+bXI9oEWqCKyR+
	 rUfrBHkQ1KUBXKMCR37NzfSjgbWSYneczhT6IXmLWcRU2a+REgbw/QwN/N15wZcUOPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SL/BSbrl";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060A8606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 13:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SL/BSbrl
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so305471eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 05:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377077; x=1798981877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBXrBJvb8eCzk4krhfVFeto2wTx42JpbOfzb5ALyoTM=;
        b=SL/BSbrliiibJVmeNZUllrYrex/L2ok6qsEFL828VRrQIUo2WGWC97tzvtZ2NxQfsW
         5xj19hHo60yxle952MwvkUtmsxtLJ6cfuznInbgp/oQ4ZHlJJU7/Q81JiquMtGeVSKs+
         JRcnoEQM6rZFKjTVSMwx/Ghb+ec3EDtGaJadMC60fcGWFG67z5PpzDTiXxZ5JjN9oqHE
         ae/gMq3YTQ1x83zKHNi+99xc/jIfG5JQvTnMVF4l31aFcbCXLWhjJH/yrf1XSl6iCC0o
         nL6ZtQIo+69p8aLrxUSucPW4LXL+SFmazxDF40iW01rTmLhwvFUvyu8t3HyjY2M726jf
         Dwuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377077; x=1798981877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iBXrBJvb8eCzk4krhfVFeto2wTx42JpbOfzb5ALyoTM=;
        b=PegUF66tf42aTiFMHTe+NC+5Kpb2Wm/CccjvOIrcz+9rN2V67C0eSgtHyGhxJ/UgYE
         uC06WhFnGEBK04TkhIRvjTiM7tweUds1hjYGYBaYdozqzvk+awwZDByFvQ6IDCBPb4Ql
         tRlQuDJzHyfN4CCGD40tGkGrOgfr+ms7xsk/ON+AUOZwXxJ5rK9U17fAvK8zmKQYQRIr
         zrpnBoPYmZXXgQY7Cjfun7/Y2iw2gE3sgwFl8gdmgmxjy4HzZUIoO7KdAf5jt4KE9OeO
         6rgIANEQji0t28ZhPz5oH6j/rrDg3jfxg85fc6RuQOZ2olmBVWbjqiqz1aALjajQxaA1
         xXxg==
X-Forwarded-Encrypted: i=1; AL+hErG5u64Q12PkTJzGQj9vHLTZo7GKbVN8OfA0NGsOEKMi8SQrxI2NVZ4fJq/Wed38Rsb2bpc/XxgfzoV8HWwB@vger.kernel.org
X-Gm-Message-State: AB4q+uGdu+Oftksr9XwIxO8pG8F6cmOQW0zbwLjhhqe9BAvISZ/8G6W+
	W2uDNhc8FG9y96/oEK551wWyvq2ma8LYi4bB5jOXvh+fPBmPtmuGJPNX
X-Gm-Gg: AZFdTZdWySZOP7+qxy8GczGo9psFG5BSUfwiN4TGr7eAenMsosavnP6Bd8JH9vLnq+1
	i9R+HuXzP2xcM8awhFK1wk37G7yCW9m4CHbT8wR4Bwnk3ROwbU5NdpJRKt+Y8niO7uqpatsY57T
	EQVPGyQElMQxSqdma+uvGBBhjOQZYdg0HhLSSzbFJQFJo9NDh9cOzl0ON/VRLW73L62mLGgmpSR
	giuAETLKYI+O+5fzse5HeXz+x7RYSuAIniTOu//Pr3R8cgFi96pzWh86pZO2FIh+wm4s0X1jCWj
	SXcdmSobiOhVntrPAQIjZ/Uc7JfDE1xfVt/1RMblbfMVaa562JJLF7vkG8RCqE8bpmV+E8nddN2
	TV+rTEm25iPrtDkYUsBauCOj85gOwnzlBFV/3ZjiKkS1aJD7nKpxu5Cl8lYf16ZE3mObFfs9dif
	5VIEqYAKLBjQK94GGly+NNsduDKZaX1fTgVYuK8Zi5Gvwr1NJcmeUH2YG76VbTV7CxcDSwvMfy9
	TJmH6pEma5P6VpcJ5eAvq7tEoHZLGWXWWW91HVeZRjXMD1TBe86+QYlaUNdVeI+iuk4L2O75v+g
	vNQIaMt2mB/Pb4tgqdLdrTP3sobK30lHtTfwIBArN71sP9eY88h7minkYTBlYI+WQzBBnXcRgM8
	u7q8A/s5rNRCkNPLJ/pw10PJkoh517s4vFAx3Bh8t+gB5glVzdJFGIkLqVXRk/Ja/55Fosu/jLh
	Jq0P+z7vylFg==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr27299774eec.27.1798377076972;
        Sun, 27 Dec 2026 05:11:16 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm34353898eec.20.2026.12.27.05.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:11:16 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Christian Cortner <ccortner@gmail.com>,
	Burke Cates <burke.cates@gmail.com>,
	Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 2/2] phy: qcom: edp: update v8 power-on programming sequence
Date: Sun, 27 Dec 2026 18:41:11 +0530
Message-ID: <20261227131111.277-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261207-glymur-edp-phy-v2-2-8248f71f56d2@oss.qualcomm.com>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com> <20261207-glymur-edp-phy-v2-2-8248f71f56d2@oss.qualcomm.com>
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

On Mon, 07 Dec 2026, Bjorn Andersson wrote:
> While the introduction of the v8 programming sequence brought functional
> eDP support for the 4-lane 8.1Gbps case, it doesn't entirely match the
> documented sequences from the programming guide. Further 5.4Gbps,
> 2.7Gbps and 1.62Gbps, and 2-lane support are both incorrect and
> non-functional.

I tested both patches on an HP OmniBook 5 16-bf1xxx (Mahua, X2E84100) on
next-20261221. Its panel, a Samsung ATNA60KJ02, is limited to 2 lanes at
2.7 Gb/s, and comes up at 1920x1200.

Without the new sequence the PLL did not lock on this laptop: power-on
failed with -110 at 2.7 and at 1.62 Gb/s (on a 7.3-rc2 based qcom-next).

For both patches:

Tested-by: Rahul Pon <theflyingrahul@gmail.com> # HP OmniBook 5 16 (Mahua), 2 lanes at 2.7 Gb/s

Thanks,
Rahul
