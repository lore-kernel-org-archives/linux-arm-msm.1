Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685558;
	b=W2t91hJD5EXPrX2+LPZF8Fu8iZRNFwqQRDUOlF2AF/P6ra2v/eczHSyytKmf4dzD11d3
	 /zYMKTEGYn/LWEPYSzkcxuHotCrpDcItDFQtNCnrODiiFIsbYNoOz0qNOPTIdnoTdT8Jf
	 RRkOydv/GJOJOirLKnmwhndxjri/ESfROxyXgWmmlEecKXxzabjsD6p/Aruyey0Mzsb63
	 vQ8vvwsRK9b1XWFX5q2JZbrX9WN4fBr4pYK5aIN4HTXVLhMMSpu7x/PgDnEV/+n66m5Zs
	 t45PAxwSqJIv/raxwXdc11U+u9+nABMwZJmfDzI9lTbYeYf4wRqE/t4+vA0AiezcBnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yp1HdF6iKeDuyxerkHwQDsrKumktC9ghM+4zoj56UPA=;
	b=WTZjEj6aXHV/pdP6Q2peBsymVUN/JGL63XEUDV4xEd0dypp9q1DeCOdvP2Fjq7z9ZNhV
	 yz6IuwtsYGQYlpLGIYOUV9dbAQZI9ks86RnmgErq3wrmuwev3ZMKdPByPb1nuI4xa/Gj6
	 2/UsmhXogIfKFE6oJgUapJEz1dxdXeiBV1xko8i/wZhQzhBxD1LiOyNOoHFtqvGjtJzeE
	 8Rk4t9RODOpK5bay24DtvP/Pja3hwNPaeSvSJPGt1VOGPW+o1mFP6XyrMv4n+xVBhfTQ8
	 9wGBMSrZldVr2EbDK/WDfpi35+iGxXgFWUuhdAw4HlPc8FxSBmV4RL4Ffh2GIzb8pkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPSs8ScZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426C8606A6AB
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 23:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPSs8ScZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84C7C1F00A06;
	Mon,  7 Dec 2026 23:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685557;
	bh=Yp1HdF6iKeDuyxerkHwQDsrKumktC9ghM+4zoj56UPA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CPSs8ScZsyJQMx282DOP0k9XZLfZyVP0xKNdVCWoFODYIrQMvF2O3ijnziJMbKHe0
	 OMsgkVfLUxqWup+D80bGWnBmvBA/mMHCgwKLPP24VCwWaTymwkvTvLoVZmKLVxmqiV
	 CjKAiDnXys3z3I4c8eAoWh17EoqJ5sH5NHfP1dbpgbMpB4Vk1+24t9DvvidkNFDZ5C
	 Td+JJG3oimHpsLFBhW8D0hxw9AbBreSs/HWx4V11x93EHEIXCuplcbq8mfUe8cvaa3
	 SFq7nLozRUFp7qxA882uTYuLV8UFf0RkIzUOrqwlNFhuct0ADt94ZMJGAiZllGGeKA
	 NhLxmfT/pykug==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: pd-mapper: Add entry for Kalambo in pdm domains
Date: Mon,  7 Dec 2026 17:18:51 -0600
Message-ID: <179668553325.339392.2962541809359556905.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-kalambo_pd_mapper-v1-1-21e8022cbf79@oss.qualcomm.com>
References: <20261207-kalambo_pd_mapper-v1-1-21e8022cbf79@oss.qualcomm.com>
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


On Mon, 07 Dec 2026 15:21:08 +0530, Pankaj Patil wrote:
> Kalambo is a scaled down version of Glymur SoC and can leverage the same
> pd mapper configuration as Glymur
> Add a compatible for Kalambo with Glymur domain data

Applied, thanks!

[1/1] soc: qcom: pd-mapper: Add entry for Kalambo in pdm domains
      commit: 103bd40a947d14ecf43e248d5538829fbccf7fbc

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
