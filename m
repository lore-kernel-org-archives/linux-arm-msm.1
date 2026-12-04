Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427403;
	b=actVK17vGG4tr8gOYUwpR0ShrbnSCUVt+4HLuV6uOCf8j4WBg0pNkVjk5XQnYgKTGxmx
	 9hE3372fEhyVBfO9fzAXVBFUwFhsM9QBk7Vt30CuSmUdw+WIQGJt0YI36XdU3d+lwfIQh
	 vvLkBfDYoOWKXxiEgG2wft2Wpv9k8yfMXoVq/HjNbJbHuqwrBwbHvRm/j5Ip1rYkX4ems
	 E4sKrE5jCZakklSi0mduMQEl+ZTC7sNsbq+30enkCChxb3eEruSA6RtQ17GX0VdAl7Eaw
	 e+3+7WOJBA+XuY3TjkS0BJ+dPq2gsVzRLg0yWN5jF0hkxIHmwe/OKwO9q8/xnGt2Ptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7v7kVWmjxvaKstEjVpBOL9GvhCn9Yl9izt69kpIX3nw=;
	b=j39gQY+nIMLTINkxi9xqEeyU6P3DbA9C1sSJt8daRpIvujiNL1JpyBI7BFuc7sJYU53G
	 WqKkzUxrsrY1wM1NQ+qDb139w1/kL7QvHP6lNVsfPmni3SO2eN+oYX1NNMrhNTdQpxcR5
	 Ta1dMVCxuUfhlvFV88idoGxM6piGxgf0ws3rAIgky+ttgcKy3IFuTUhvFZZd956fF0VaD
	 Oci6XImNuOgKCAWK9LkMNGGxV2CeyGwFE627GkSWbjbLrAbLlnFg9CjGCSVcoXju8mMBX
	 wG/zatBoYDOJlc/7jsb/UJVvVpGwkIwt2MUQsdQHdPUHna0HkAjbRYAFLiDh8HHC+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm2C8NOs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3971C606A6AC
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm2C8NOs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D50E1F00A11;
	Fri,  4 Dec 2026 23:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427402;
	bh=7v7kVWmjxvaKstEjVpBOL9GvhCn9Yl9izt69kpIX3nw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vm2C8NOsLAVzgGHZItI8C9Am0p0jeGNP01unks/hc0zVo50bOAOWUlOg7hy00OqLF
	 tM2B/4k1V+vKcR/YAEc0MX88qpfBz02O3cug8O0KNbDeS8mhsgpH1SMwNWirVMNMWx
	 n+grO/6BrcmRru7FtJuhDLBW4cX/ozOIQVlSLuJ1h4NkEfyXMmwQfzZkXnQXAHBDse
	 1ac8LYTpk7k2gjdk2EIad0q025n8riD+RxjiWqLcf/x460dJVlW1zADQdrZULHHLSp
	 ZWzNjZr+EZbKPgdrsGue1CT5ip3AKXsS7q3PsAokMrs2TUeY/1mqPM9TCFqv0g7L4L
	 ETyiW5sTD7Vbg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: socinfo: add the SoC ID for QAM8787P
Date: Fri,  4 Dec 2026 17:36:03 -0600
Message-ID: <179642739330.1649732.4878169700890445750.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-seca-socid-v1-1-cb14ec6a2c17@oss.qualcomm.com>
References: <20261130-seca-socid-v1-1-cb14ec6a2c17@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Mon, 30 Nov 2026 12:09:16 +0100, Bartosz Golaszewski wrote:
> Add the SoC ID for QAM8787P, the automotive Seca SoC.

Applied, thanks!

[1/1] soc: qcom: socinfo: add the SoC ID for QAM8787P
      commit: 0e270dd71060c9bbb6e7184fdb09201cad33c79e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
