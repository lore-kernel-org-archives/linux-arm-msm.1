Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826788;
	b=O1WULmmT7sIIpO67ZHO2P+eZ2vWkSW//vPI9K4oFmvxi4f1gUlHZKWon+OjJgbFjP4Tt
	 X0MUQ1B0lsfXSYkrB3CfIzjcTwPPRS8fk4yuQPw+QIoK2VSh4Kh3Yp1XlIqbx2dvJ7eFs
	 ddNzNvMUrVWOwZ5RHGSkgKycQi7opvc6LCE3eqqE5LPPSPFPBYrSQa/aFAcuFMWFF+8jD
	 k7ymiCl7S1um2DCXNxcblXmWqTQlG8YK19aFjz1Bl528d7p4PmrTGNNolwKDAd83WqisO
	 ifaoRbJVOmEcHXWjQnpliPbnvgsTyIFpiKWZvmVxb5iMlFF8jd5r7BPunYbJb3zcciA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
	b=xzzmWA1PXEvUE65WwgMZAyXwmo3HXBQwyj2ANn9D9OpyEQvhHWQKhB7D9i1u56sBcqhO
	 i501ez6f4l4Wi8q+cDdtJnFXfa5F8qVmNS66bf6s21B59LK3flqD8qrlrz6ypYGjf/uEa
	 B2+3Jbvte3t8eOFnEEfKHaY1Tqpu8InDGuPoSRV6zUmqZFw4hfK+F6Zl3FTO2H8wLWBMK
	 UP93DGjo0+6UI3HrTUwEi0ggumr7kBblQ0nsafuv5BaqgubuTaop/IiIzDgKilXOD8/g7
	 dGbuNBE/UDnEUdP/qYsyqWLfw/VEGfqfm+AkdtHtlKNYAbNfS+1e8vaKMnHdAiNChkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf9P7HdQ;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1543F606A68D
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 18:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1543F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qf9P7HdQ
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86662cef137so4558173a34.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 10:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798826786; x=1799431586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
        b=qf9P7HdQAvRpXB4a8jihlij4ywIKDz3pLvqSwI4zf7epUps47ovNhc9qqUEjCG3IBb
         1F9PfGJDLmFXeRCAuE3mUrPskxnTEZZJcLpSyxgYyEBPAWbDV2jNPDmtCAQ20H4zY4hO
         kdvu64xwmvSo6xz+AfBOsZ3g1Zk91ERtOMhkJMZrHtRckdpLY/U1rZtOGd2ak2372LVI
         kRjM8Cb/vFcCtBQJjRlS5BT4ZoB9S1BHsKkbuxACoA/J14zoxbRskDdqGjk2SzB7pE0j
         RaYTeyYVi5GPRsULPpVDPVu8bNygS5HBAg+X/FkscL8gwI4waU69F0txC8X9+z4TnuHd
         0Few==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798826786; x=1799431586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ukwe2SJAUD5MWvi14pIIjffXzcpvVivZh5pTpRDG/UY=;
        b=xH7mg5Y75DcwTXB0ssKKvnwa1/EoUMKETGHigjFkd/9hU7O1FDMWJCG4hJB8rFbJHp
         3rsmsLXydlACQ7vTY8pIGKmRpEVlL9PM2IGm2JV4kvEFFIcW9ufsRgxsi5EyxPWFOl41
         eRInaDHutN6CsG1x76CprTrDbRybV2WynUIKEavRs+wRvjz/kj5jxau5i/WV/A31VUju
         /ze68FZm61USd5T4vbZ4U06HGdZxgLum8LSVad+JdahCJbbzUzGDZTZzwCicwmmva6dY
         A0kbcWrB/KDvUn9hhgZrum03F9s/GYroA7xwn/Yf+qHkX/30ig61yRckOpoOG5iOpFRE
         Xz8A==
X-Gm-Message-State: AB4q+uH/qv/CZTxPlLuYS/KRaKUDXmGkadiL1Xb9Ygejo6YBHV60IVd8
	AN2tHbwD/H5hsN2wYIrQBKMdNLKHscnjFMxjURElOXH3MaqRwWyFmRwnN4FhHve+
X-Gm-Gg: AZFdTZe7KTRrmGQPEI014wUthWnA2jFnvOCgiRFt5rZ/PO237TCwvWD9nimjQBaZcrw
	Ws30sLHwWNmt80PQjDTsSfp5FaeHsnQHhFvBSF9oN0m80Hw23igUQOgUZxOCf0ZeoL3XAB2lhHB
	Zb6YhaSl++1EMgD8ZxJg7HAIT01ah+r3i/GZkJ9xTJdcVCycZBQDmR9AW0cfE35nTRPCN752b5a
	EJ6plEF/J/2h+gi1jK3EDd9aYEkcaXAq5IPuZzjfB0UoO6NSYBD7oMI0AzrtRRHrRQlL84GDiTj
	u/2ljQ/YsgoCi1K2AYUkBybgaFEFR3L/XZQd1HXf8hPu38jLl1R6Hr1ciAUL0WvWnxSqwMBKZkC
	V9Km/sS9+Dvs/sQySMHce2dMMC3I2G2JCgeF8WqSgAQJF75diqEmDqrHDJr1xSeZDxPUzdiHTVf
	kK0ElolYbjcPc9vUmK0ovI9K7qV0Q5u1CPADJGg6+d51HZ+LF3uCGIs9y7wvr64fOIqUjxtzrc2
	eD/vxIynL6dmwq6nKVgpHeuKDWtAtSx0XnQK2kD2SK0sLWwhoJ57vo3HTI/JkGsXcOSiN38LiLh
	vNgeSnUiZVDx8k1EucupqaAelbgGe03bp15/c4QXwkUssPS3yZlUQXGeSN5aL5hq45xGsZ7I5Tv
	EFAFZGjrNbOcuI5DCxIeogrRy/xU3cfVQNbCA1Hg5vA==
X-Received: by 2002:a4a:ee0b:0:b0:765:f458:5030 with SMTP id 006d021491bc7-765f45853b0mr1886049eaf.12.1798826785709;
        Fri, 01 Jan 2027 10:06:25 -0800 (PST)
Received: from 348f239e03f6.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5142ce364c3sm31160753fac.14.2027.01.01.10.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:06:25 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	abelvesa@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-clk@vger.kernel.org,
	bryan.odonoghue@linaro.org,
	wenmeng.liu@oss.qualcomm.com,
	James Reilly <jreilly1821@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled
Date: Fri,  1 Jan 2027 18:06:23 +0000
Message-ID: <20270101180623.20-1-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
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

camcc_camnoc_axi_clk_src uses clk_rcg2_ops, so it keeps its source
selected while it is disabled. Since commit e7b59e1d06fb ("media: qcom:
camss: Add support for VFE 690") the VFE code also scales "camnoc_axi"
on SC8280XP, which moves the RCG from XO to a PLL.

On a ThinkPad X13s running 7.3.11 the camera then works only once per
boot. CFG_RCGR (0xc174) reads 0x207, a PLL0 output, after the camera is
closed, and every later attempt to open it fails:

  titan_top_gdsc status stuck at 'off'
  qcom-camss ac5a000.camss: Failed to power up pipeline: -110

Use clk_rcg2_shared_ops to park the RCG on XO when it is disabled. The
register then reads 0 and the camera can be opened repeatedly.

Since commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources
by the highest rate") the VFE lowers the clock before powering off, which
hides the problem in current mainline. v7.4 and older do not have that
commit.

Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
Cc: stable@vger.kernel.org # v6.18+
Signed-off-by: James Reilly <jreilly1821@gmail.com>
---
Changes in v2:
- Drop the second Fixes tag, for the camss commit (Sashiko).
- Move the AI assistant note out of the commit message.
Link to v1: https://lore.kernel.org/r/20261229192318.19-1-jreilly1821@gmail.com

The problem was found by bisection, and this patch was written, with an
AI assistant (OpenCode with Claude Sonnet 5.6).

 drivers/clk/qcom/camcc-sc8280xp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/camcc-sc8280xp.c b/drivers/clk/qcom/camcc-sc8280xp.c
index e260b2983e4d..f3aa7a6b13ed 100644
--- a/drivers/clk/qcom/camcc-sc8280xp.c
+++ b/drivers/clk/qcom/camcc-sc8280xp.c
@@ -664,7 +664,7 @@ static struct clk_rcg2 camcc_camnoc_axi_clk_src = {
 		.name = "camcc_camnoc_axi_clk_src",
 		.parent_data = camcc_parent_data_2,
 		.num_parents = ARRAY_SIZE(camcc_parent_data_2),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.56.1

