Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058560;
	b=UVB5ngMZWioqhcXaUB0II8Aw7yfklE8t3H7lpwgd1VzfDa6ws4cpGOLa0LfQtOgb/ke8
	 pDjFIEqHMZmJdw8G1sBRw95DL+9iY7WpnG18UPHeovlpf1v4kjItYJUIOlx9IUDt0Gmge
	 QRj3cZ6nBnl20DkGp/8CBuiVMYSeK/6g1lpzcqgvkA6eTBAYEM92Gsyq3CQxezd9/xY9y
	 ZjG2Suc6iCW7Ov4HgSSbxSzbODjGqsYnvNgXmmAB9oiOAklVIXKxVR5BesuGkAbKOVfkQ
	 YSBM006dkqu85UB/nlbREXZJNfkqkAik7vtTdm539Z/l01mkg4OttwQH1P2Ado/wwVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJxUU3DgwotjPRYvp1/kZnMLWuHUKn6oPPeHSMzbJcw=;
	b=L6umdmFLDKOH6ogT1AEHBonnINA2x1g+8ecIp9R6fpzOD1nI9wIg+Pd9jjlOq2qxOfys
	 Rt7v3C9k/RWgEq+jdpTDWAWm7ZDr0XeajNEPt75qDXy0rzoH8ErlyUpLx18I2Z0mtewPV
	 pjeEiohsEEOXMLQkVuZ+LXmncQVzpt1L9VxQ8HLwQCLvOUXcJcmFUl2/AkxN7mV09xRzY
	 PLZ6c8p2fSJq1jEXcGhcLXL3127gu5wwJdPPk4wFWaaVLa43xlG9u6TU4MbB4gdSf+ycB
	 GjTTkuLNw/YcrpLZDGBs4lElHX6OOcfy189Vu6L39PMuI+COp7SWielBLaFF7cdPm7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIuWG7xk;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9F8606A680
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9F8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GIuWG7xk
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so93024075e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058558; x=1796663358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJxUU3DgwotjPRYvp1/kZnMLWuHUKn6oPPeHSMzbJcw=;
        b=GIuWG7xkRo4zQz0ImHgguKh2LDZKJ/jIIgJC6ApYxh9mmHDu8J3UXBAPRdhiVVn98i
         cOlOK1mhF6bUX5XJY0M7w1zq7h4Ci0EkewIm1IVLh+aXFZy4sdwVqtXw6mPjTtNQnKAM
         KA7ppANeT8yM8rWPrrAENd3rEfyaL017gdVQl86sfeVSW5oFNVjnsfFLAGLBKDmcNu60
         rjn3/s75WUuIMRFKGbnvfleThy6iyj0rLVD//SbCg1oEGEHLISrTIrClY6OpPWqN8Oc8
         17/afVhBFi06+3pHZ37IVi+fOUJ3O/P6gW9Gk6lUnbKVSGwNNDpru3+cSAELanDRQx3O
         Zwkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058558; x=1796663358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJxUU3DgwotjPRYvp1/kZnMLWuHUKn6oPPeHSMzbJcw=;
        b=t400x441KFO0cqrs+kJRvkPftDPiSVcImuyuTEXLrm1qeX1J4sGUTkxd4ioYCYf06W
         MQ3rEl3LdogzeA1HIptzvZzP7gpYmM5LhOEp2I7qrkZeKn9cNpA/FxvFYoGkONaeyVjR
         TNhDMnLI7oYu3BHJO8Ge5Kg31/rtkAKJQ1gBBd2OkY1uBISg//fhSmZUBoXVJGz4Rltl
         LW1MdZlBPbuc3dUweI/QSAA2RX9hIPWITZZQfcPF4LBd6uQnBIv/FIle1ysmEbym5tvE
         BPhttxPTeIPeECfu3UN/wDGwjhBuV5fBzGBHMiugQ2VPs+AoqnwEAqIHBd05vTU8wEOv
         yxgA==
X-Forwarded-Encrypted: i=1; AL+hErFrRLfkTaWJn0dfRppkfKLqYJr/NKNV7UmdteV5ZfAqcCkAPclG/qSSAyeeo9fOx1YGGUFJfAlJSDsydh/6@vger.kernel.org
X-Gm-Message-State: APuU4Z9d/lw0/RajrfViE0jMIi+XVAkUC6Mknlxym4HgARJw0P99Alk5
	MuMu3C7ZssDcPQqK+nM180/gSheUVd6ok5TObltijMD3Dpg/Oo1ut3rQ
X-Gm-Gg: AZFdTZfcs+r9E2A9fnNOjK2SYCNnq37QIoSb1w5ZbheJMI3WawSSuQGeLVKoNzoVWPl
	ljPNtEnUr/xwSU44kLlg/cZSc6KRvbnJ66MOWGRo0Jsnv+J1640w4srfKtnDIvd9zVXarnEpfEV
	09zE9cdmn9JBgEVVNP/kiE+PVUPY2myNAgBQ6lZg/n7kV6/Ddp4A/HYpYwSeMiHKee4yo3ALrOu
	PlC51s5PDOOr0OrIecmJt3mT24nmwkhr/hjjVFDjpA7KAbVj+SicNgPmMRFX5a96uzp0HPD749/
	SLceJ1MVNxuusVxZviB0eJSGjJxPnNUcDtY9Cs1oweCrbqUs+kS+Se7Gn0yn4iuvHDU92Q5d6io
	pARgk++j2wyB1XQAdWbMee+AsJhg0qyJfZS2Kk2qqcwU3cI72dekYitDdLYAw3hfpB+eQ5ij7uY
	D6XuvSg3IVB73GAjom+4a5dkxJ7VNDI/BsNi1LVOV14L2PPmiztATYNaHWm0wFdguCe1P5dBPIK
	9u79ffHwC9edyZpJQyUOHMCkxASdmBG0nrObrBe6SXdYNYEBMZUt/tfYpOJDrMNfEDvRtM+Ax0e
	m/eKxMXYNE8e3sDjbnB5mrBjaKQbtuGlKrE35JcG4dE5uKHRCCZhS6fCA5T1onLop0Ehl/GC5Ji
	qNoExbxbYYaJiGrcU86gwwLnU
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr697622085e9.16.1796058557881;
        Mon, 30 Nov 2026 09:09:17 -0800 (PST)
Received: from grig.fritz.box (2001-4dd7-b726-0-868b-9925-e1cb-3b72.ipv6dyn.netcologne.de. [2001:4dd7:b726:0:868b:9925:e1cb:3b72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009436075e9.12.2026.11.30.09.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:09:17 -0800 (PST)
From: Vladimir Kanishchev <grenudi@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vladimir Kanishchev <grenudi@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/10] clk: qcom: several fixes for stability on MSM8996/98 platforms
Date: Mon, 30 Nov 2026 18:08:50 +0100
Message-ID: <20261130170855.3784416-1-grenudi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019-msm8998-fix-clocks-v1-0-370949e4d8a0@oss.qualcomm.com>
References: <20261019-msm8998-fix-clocks-v1-0-370949e4d8a0@oss.qualcomm.com>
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

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)

Tested on a Google Pixel 2 (walleye, MSM8998) with all 10 patches applied
on v7.3 (b4 shazam of this thread), booted from RAM without
clk_ignore_unused.

The phone stayed up past 110 s with a shell answering at 1 min 55 s and
2 min 1 s, and no reset. clk_summary lists none of gcc_gpu_bimc_gfx_src_clk,
gcc_gpu_snoc_dvm_gfx_clk, gcc_mmss_qm_core_clk or gcc_mmss_qm_ahb_clk.
clk_disable_unused raised four "status stuck at on" warnings (vmem_ahb_clk,
vmem_maxi_clk, mdss_ahb_clk, gcc_rx1_usb2_clkref_clk); none is a clock
this series touches.

I did not boot the base without the series and without clk_ignore_unused
as a control, so this shows the series boots cleanly, not that it fixed
a failure.
