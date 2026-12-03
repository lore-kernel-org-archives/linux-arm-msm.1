Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339222;
	b=ISIy+MOH0EmX13HFM6gsffg3qOKFBvNkclTKuc3JQwXHCyS60T8Fs/oO1oke3jlhspVE
	 NcjdWALb/vbofvJdk5AHjZT/yCQUmPQ0AnVt/ZOYQMv316HqM9Z7rqecYySCbQkgxu37J
	 fy3v76Q6WeYqU8bJ/GmDa1eIdRHXddfXJn2JJcKTBLKwFvvWeg+ZT782Gw6R13sF9h1PB
	 I2hZ/0Ie0OLW+rIVmqCmBEyTUleWXqfRuATpVrs4NtaD5uYvmIKRfvO8LOTWTNKBZ8mI0
	 z1uxmqc0iVayxh/8GzhFBWI43Udpis3bKAqZCQvFtBos6WBscXiamma7LI6AJ71SfaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HLRPRsg5LfaHH23qYklqBWofeTdO7ppexaXUy1tyuno=;
	b=nDjM5SAa2o6hYS1b4jFCp6UIaSZyuxnZJEH9ymfBar7vGMNeuJ9Y+5uEv5PmXIoYHzBV
	 f720yI84OnvtatTYppODOkYoYXgL4/VNMZpHeRwoXjWpZKY5oDz45hl7SFj3ymrJOn5O4
	 oCz2i36hR+oPjcP3lUTcMQRJlxNk4yCBejgP9HlYAiIqYzkEs6hrtvDpEegRMHlqZoutg
	 PlRKDL2/gHg0T8U7aki/dMfVbsRPg34OA7MPTYwjSAV0eJ/0D42jfYhwyIQ2fqBoXkjf5
	 zYv189hidto2ytaukYfHPpHWZwE8UpqB4XoY2UPsB3d/KFAXi3ZNoU0KpXAIQUUJrTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+7KqqIr;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA110606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 23:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA110606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+7KqqIr
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso2859995e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 15:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796339220; x=1796944020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HLRPRsg5LfaHH23qYklqBWofeTdO7ppexaXUy1tyuno=;
        b=r+7KqqIrP+VZAAQp0bdZPrTAZpdfV8SvRPTD5ONDZkIU+noORo7Y4HZRzxhtkgowFg
         R9mC1f73WCRvlJOHei0Osb2RbmC7JmCsaVxlldjenowZrgvDLMTmICsubY+dz9yxbNGk
         vPiULOFWnIyhY1vC3g656MZsc6sKnHWSfkdNcIQw1mLTLJFMvyJDmDGDbXcUgUgNwF4G
         fX+VwgT84ZPkzQAdlLWclXo7EaFH5TrL4NPBRrrHvT7owemAwSV4rHEkjMWvnkgvGuxY
         RoLXDdU4Jd6CYhc+MOZkeAVmwuoJg9Re0SvSrsi28iWT1SQ5ShrXScdzj6Z7gGWR6hEe
         rKMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339220; x=1796944020;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLRPRsg5LfaHH23qYklqBWofeTdO7ppexaXUy1tyuno=;
        b=t3SaCHzFErLB7K8miwo3ASDjC4npl/nyL50USdYTVA25DjJE/fFgB8GG719LgyfU0b
         4lzIpMpAfpOcaaSPpWgE/9mM3NMdz3O/77xRj3W3JIpkNrFpTNTl73oQepfpaFCqkkSM
         cqkHf+7w/LZWrds+ZQE/MEn5Df+Qq7hyxFGy1THez5c+Umocp4QZ25SZdfkwrJ3b7hCi
         81Dagw2WOYg4U65fZQ/BfGALf2aVO0ImwyN9+MZW3De/piLbjlDn9lvRsZyd+B8pL5DB
         MNJRJ/9nOsFkH1Kn86gNpBTDRZnRKxlPU698gLYwTHM6wCPqWHMZcLn8Lq98L35BxM6l
         4whg==
X-Forwarded-Encrypted: i=1; AL+hErHNzHTIyJC8Ij8jOg/vSEuncOeTMJN9qMSc/FXf/LUlWliQptW+nC3Lc5G7fzbcEWBhYFoJGbQGZN3cFTuO@vger.kernel.org
X-Gm-Message-State: APuU4Z88Teq0K9kqP89KY4uWyHMcrMepcgR/xnOWALTnDuMKbrdsDURK
	M32Z1fvzASxktNaO9dKCqnNs4B/26SlQBpzOza1iMIZHmk6nf0jQMqgrlBzaUIyv5B0=
X-Gm-Gg: AZFdTZdOvHc54IYV8G03oWyC7/k/Ilt95hAm3C9GyRQ1iTHJDq5/f91QDg488+E+FIV
	eZZ088WIKh76kN+FAjF/bRL+Ly2AfkibhqXw/6GSvB/5cdERhFouBBAknqPste+S4kVG+Sjbl26
	MPbNJpIEJlvABP9M91YuekVLGfcCRLgPRhKb1XbO4mo0QVNJPP9sCJWrnLlLYHfGRkf/UsZ/4qV
	TSFGPErb8e2UKLhGO1Oqz9f+i2Uz3bwOFD/b3nsKb67GHTG12kS/XFHS8h6XZeSB0xVO5BqMzVx
	h0B1twNU2ys5+hgxZKDSQxvOutXxofEGqwXWOJyJkWYbZKRbJK8OqPjpe2uV5lrlVkrk6p0BU1+
	kxvKJdTak6o3S6kyqcDCP1vXs5Z/5pd9nj/pmlDXNjQYK1b0zPQW5RkBS8xxeocYS5TEDiYoZTO
	SxUe/9CvgZ4e6wEVutzTYVrh3c4tdOYAa79nqS340+fDM9BEIy6a8mFT7WdkCjh64AONBiEsCxJ
	0se5S/iiJHL1rHkvKD1uVuHIxkDXEEdshAdut68xXMwGp04B6OAwVbOcsK25MQUbU4DBugLUVie
	4PVjYQvSrEFeDrkYaDbWUxB5i8pHLOkiBCnli0fHRrv+kT4gye2yQ1eqJ1dH4DNluaoS55rtEaE
	=
X-Received: by 2002:a05:600c:a02:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bbeb6ec6a7mr2721915e9.2.1796339220170;
        Thu, 03 Dec 2026 15:07:00 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm1882851f8f.57.2026.12.03.15.06.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:06:59 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
Date: Fri,  4 Dec 2026 02:06:57 +0300
Message-ID: <20261203230657.484573-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179633666754.709212.4451234231315578019.b4-ty@b4>
References: <20261128235912.978710-1-vlwwwwww@gmail.com> <179633666754.709212.4451234231315578019.b4-ty@b4>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 04:24:30PM -0600, Bjorn Andersson wrote:
> Applied, thanks!
>
> [1/1] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
>       commit: 4b8b733f3b2d999cd5f90d817c11f33725796a8a

Hi Bjorn,

Please drop this commit for now -- Stephan raised a valid concern
earlier in this thread.

I re-tested on SM-A300F without mdp0-mem and couldn't reproduce the
underruns, so the original issue was most likely fixed by another change
we made around the same time. Looking at other msm89xx platforms, none
of them wire up a single consumer on its own either.

As Stephan pointed out, adding just mdp0-mem without the remaining
consumers and sync_state() doesn't help and only complicates DT ABI, so
it makes sense to hold off on this until full interconnect support is
ready for msm8916.

Sorry for the noise!

Thanks,
Vladimir
