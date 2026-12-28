Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483810;
	b=h2jbqjXxPlyZSY4GG8yFsotCCUfD/puE+0jgrWsUtL/eBcfNW2opxII3/WgklQkUX91C
	 LbpE6mAHqp9IsnCoiQde78f8xdInKa8d8mdqJ814nN89eANr0P/79Ot9kigudPir2AwB2
	 8X7dX14Ic4TIuUozkjLIjdilGZvtAOgu+804G2OteO0XeDEsNoT0ZmvPTwzLexBWR+NI5
	 +9pRJE1xZLmf9kpf+6Mp6JfSL0X/F38aqNwEs5sSCsc7lZ+++JvxJg6dCeE6KiQmlKa8n
	 yxY+8Do2l26Hq2Fur/wLFw2RIiJsCljcsESYN2bRzarcvWd8fYQZBu3ngm8GHCacwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=An6iyXVDg8WxaC9i6+BPmxne9OVYx2MTaGsDCvIIeuo=;
	b=15b5jlLE3tTsSq3s9gFsTL5onLmgtKM3YdfKD0rG9xxZxhS9YTXT2LYLVpr9Ch/sBNFk
	 /pG5xIMp3sQ2J4b8VxmJdO+CwFWLHq7TUT+CR7ahs+EIBqPopanyjdE75jWhGjYi47Aiw
	 XWc+29l7Fzp7MsWZHYGWhf5qO5TsJxkYX7A7wsmNnbq8D8UH+Kk9JB4NpzxknAvX82AoP
	 2uDOXK+K3UZwQ4UpYbPGtk5vcjQb0FpmY7UMxSnFhvDrsRgFnGoUG97bujJ/StsjceMeF
	 aeIqyNzOoUd4Y8yVL5pgw6xw7io8ecxb4QnInYFKdQbGNi9U7t7nEDgSFdjbBcgASuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui7xckeU;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B120606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 18:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B120606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ui7xckeU
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b7839816d1so6950001c88.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798483809; x=1799088609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=An6iyXVDg8WxaC9i6+BPmxne9OVYx2MTaGsDCvIIeuo=;
        b=ui7xckeUbF+7eqlwr4A2y5i212KBXiPN8d9Mi408Xc/EcW0EP8I5QoJaUCzjLUihQZ
         bwciV1UEZfB6177JSi+MZAVOsw3Zm/0hypLYEPkFAUfdDe37+QHFRLNpTb2yO90NuNLC
         ZxQN1areBSocCuIjFHvX5mCXrtr8PkQyhjc2jr74v19WOH4Ro9d02/IO/JADI2/SJS8f
         nhvdbv3Y4ojSvpqWXCZLP/WjoTE0skOTp4LhVUFoGJMYjYQUEfzfah55iY6/KLpWmEbJ
         sCNVYD5e0t5rfAWThDbSSXtjcL60xDbKLoRKb3k7UrIJ7gxm/y8tyeCCqepFIbrRp0X6
         LQkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483809; x=1799088609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=An6iyXVDg8WxaC9i6+BPmxne9OVYx2MTaGsDCvIIeuo=;
        b=G9SMddXonioXDrie4ToQcOYHpWnIAFoIERHb8ymntDlFKpYdW5JwyKIWj+P86QpDzV
         6XZekvlbM0+b+1zlCn+XOVeun2AXDy7x/YLefWcU/fDTtWIIrncnD2ByMt7OiSYOfBsf
         nkMTPbJczG5t1wRLIVJo7sTTG32nlQZ23M00pYzHW5aP3kaBEPv9vZAVl1NvyIU9q5BX
         U0kUI/hmHFYx8B5PDuVpn8O25k2mv8zJ0joryUMeeLXh5nWewz4Jd1u1QNS3WTFF7y+N
         XGFs0PO6cbLc2xB9EntiBt40C89hGu6m7ymwe4nxP1ClR3mlqL1RyqA581alQiv2/b3e
         XLTg==
X-Forwarded-Encrypted: i=1; AL+hErGgDwK1RThERvEQxbtMVY8/aHYWzS+Pvnj1xiLKZMsuhwey3VsYZD6hLTiSdSECcIjJ15M85wt+4TRHe6EO@vger.kernel.org
X-Gm-Message-State: AB4q+uHjknjumGnbxZ5MS1e7aSPW6M0seO3KqEIXGQiXr/fkLHGm6Xeq
	NO8QXCiAL2RSNUzhlSSfjtFXT/ijMUmEkKuGoc4igrf9YhMLPp5jWHKs
X-Gm-Gg: AZFdTZepkmpkH7RusK/HXJBNa8FS6JuSioNQubNz3s4LiJaWensff/f3HImoGyGn/7P
	Oa9pYhwWz24ZYstPeRZ08E05rzbuj11yRO4YeSquGcrJG5oUTSqXv6mXqavtZca/jlyxXE83Lxa
	ZbzAiQOSfKCm0yI+cqMmzJnpGLByBh9/+ZvnQ2XsQxiexEV5ZGvDd0b8ALxL845BIUo0Cez1p7G
	T0CBTt+MMDwdjhrFNxMLu33jryBhSqgNp9DXjltMV4uwyGxlbDYx3MOrvsHkgNo+y31MtuojBGS
	A3O8zwDf2ubLTCvezWP4+2TQNzCXMu3qGY7N69Q6IW6ADfI6988dwr8JDmB9lfNY4+F88jQi0Md
	TB2i7CESM0njuXoymVlvSB2RxHhitzmAndSx5EPCnZQLA5S/JXON1RaDWjscVm+FB9X1665VW1a
	BwQFej9VT9aPVYK/XSMuMDYUDmqq0SdF6qNOXFaP0eiaa3Tbw152fmKw37HmYtCE1wDjhvOjQPb
	4r8EBTAbemRZ2zAOqRI7KcfztgJnLakI7sresmPnH+XOGytE/E9RYWSP+47yacTEin+/vld5zxy
	nHbVXmKnyncpLfFBjCw9ttQuupiF3vSAT56lHui3rrAzQxf47+yJKKlS6m/IHglUPAA2zwdMysU
	l+Bg9FUsiEhES
X-Received: by 2002:a05:701a:cc4f:20b0:166:b307:5855 with SMTP id a92af1059eb24-1c9adab7401mr20567233c88.0.1798483809154;
        Mon, 28 Dec 2026 10:50:09 -0800 (PST)
Received: from localhost.localdomain ([2402:8100:317b:9d36:1850:db3c:f557:e4ec])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm83138626c88.13.2026.12.28.10.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:50:08 -0800 (PST)
From: Shubham Suryawanshi <shubhamsuryawanshi646@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Swati Agarwal <swati.agarwal@oss.qualcomm.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shubham Suryawanshi <shubhamsuryawanshi646@gmail.com>
Subject: [PATCH] arm64: dts: qcom: lemans-evk: Fix swapped secondary USB QMP PHY supplies
Date: Tue, 29 Dec 2026 00:19:27 +0530
Message-ID: <20261228184927.7699-1-shubhamsuryawanshi646@gmail.com>
X-Mailer: git-send-email 2.47.1.windows.1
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

The QMP PHY expects the vdda-phy supply to be the lower voltage (~0.8V)
and the vdda-pll supply to be the higher voltage (~1.2V). But these two
supplies are swapped for the secondary USB QMP PHY on this board, feeding
1.14V to vdda-phy and 0.72V to vdda-pll.

Commit 932113c3c778 ("arm64: dts: qcom: lemans: Fix swapped USB QMP PHY
vdda-phy/vdda-pll supplies") fixed the same mistake for the primary USB
QMP PHY on this board and for both USB QMP PHYs on the Lemans Ride
boards, but missed the secondary one on this board.

Fix it by swapping the two supplies back, so that both USB QMP PHYs use
the same regulators in the same order.

Found by SiliconScout, a tool I built that compares the QMP PHY supply
voltages of all Qualcomm boards.

Fixes: 224d718f2f6b ("arm64: dts: qcom: lemans-evk: Enable secondary USB controller in host mode")
Assisted-by: Claude:opus-5-6
Signed-off-by: Shubham Suryawanshi <shubhamsuryawanshi646@gmail.com>
---

Notes:
    Compile-tested only, with no new dtc warnings. Not tested on hardware,
    and dtbs_check was not run. In the compiled dtb only these two properties
    change, and they now match the primary USB QMP PHY on this board.

 arch/arm64/boot/dts/qcom/lemans-evk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans-evk.dts b/arch/arm64/boot/dts/qcom/lemans-evk.dts
index 603a3fa18..f5fbed755 100644
--- a/arch/arm64/boot/dts/qcom/lemans-evk.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-evk.dts
@@ -1253,8 +1253,8 @@
 };
 
 &usb_1_qmpphy {
-	vdda-phy-supply = <&vreg_l1c>;
-	vdda-pll-supply = <&vreg_l7a>;
+	vdda-phy-supply = <&vreg_l7a>;
+	vdda-pll-supply = <&vreg_l1c>;
 
 	status = "okay";
 };

base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
-- 
2.47.1.windows.1

