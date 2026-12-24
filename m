Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125332;
	b=OOFaQSChxbX+64ZKZr3HX22ZihhPtoHB7u5mCeTTN0QdKj7eQlH+Njtya2sS9JL0k+k0
	 y3uPRRxw7URcYEvPGn/Qe/PU9qO4Df6LNZyeSR+PyUVHEQqhAOZLUj52/373EvvhQ2/o6
	 Rgv7VipcbtUx8dfyVBfSWK0REGbXjyJOuPRVfN2iUEM+uNwAOFmTis8GNexRk1dUqG7Ma
	 8OovQIr9sO2oxknj0HuH0XDi5H8O74Di25l05A1vcPC8QpLvuvQj2CjYpVHHFi5pHEAwJ
	 +CwmUoy9ciUEdlmod/XMIC6Z7zg4BzFZb8wiMKXK/LfRXXEfdXAmS8GJ5J/xl3ZHwlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8VYWb8ucIydJyDXAWgYL0Oilw3qf9ovfcd+jmAZn9zM=;
	b=bvbdJ0sZceVUIHdc1NMBuGuXgth7uPfO4IXRw/CxnOw9RRAEs9HsHlTCbKx2aP2H8YPV
	 bAcOXj1G8GpwcOwjDOuwd6T4f4MzBhuxgRFwh+m8rf715qnGNxA36grAJNuMnfkpPsxCx
	 hMwj9MKd1S08oSqRjBPgRmgvgBThqQcrLTt2VK2wQFZQo7JMSwv1RiF9uPUEkp9mfoZ2U
	 wQKFVh+r3NCTOwGDfP/JI00dHPBRWNkONWfcmplMJDvruEM7vrpQCNOpj0bh5kLkh3fWX
	 w/r2RDvLpdc/D+/lxinxrIv/C5qWlov/oPCtHTBp0Yjc6nOelhrriLHqjGQzUMTJV6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TH43x0Cv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FjPQjEXS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A4C1606A685
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A4C1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TH43x0Cv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FjPQjEXS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3JI43775992
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:15:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8VYWb8ucIydJyDXAWgYL0Oil
	w3qf9ovfcd+jmAZn9zM=; b=TH43x0CvIiNhKCGb2dyjkzdGlD/Eevaujh84f7yf
	l2Jj4fDukEyjhzBVF+HkSNH8y2NXpvzKzbfH6ccyGOxc/S82t+2Ir96cMeIhSPsA
	jfOM1b2/lIj14yGWpOlN8xdKkhsSB3ynv3DmgBh4WdCK/QExHDwfg+2B80nYE4cs
	U8xE5EEcobNIoQHJr2Fi5PzQAbux/Xg0oMR3UYI624DxBuTl2JdZxvn6IRhDi9Bc
	SSDKr0AV5a1qkzDRQ3euuN+c5f7S4AJRZEATT5A857GfI/11BN2+VSttZLolpjd3
	iZzRn4Zw6LFkMhLqo3eVwMqhv6t4SAWXWjmVf18q4WCWyA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bvp9u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:15:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3931439eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798125331; x=1798730131; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8VYWb8ucIydJyDXAWgYL0Oilw3qf9ovfcd+jmAZn9zM=;
        b=FjPQjEXSx7tnWip1t6mponwVRe6MB4LF448JzzqgH0qXzX4FnFRLf15LvlXd/1wpH7
         cH/lubTUDS9QyhK7cS4QMPcy8CEE17xjhqi9+9BvfSQGYwbhtD8ybFPuuUu+fhorCFMr
         uic0kdwWRcevwru3u+SwiPZoZID0+DKmxLS9h2jK9bxJEIhXSVFQq3SRNtf6Qd54aUUY
         AW1tEg9GxUoR8ezE/0rBBGOvnznyUu5zWjl2+LUB1VwvHSyfvtXFpJfX9soXvmue+bnJ
         EOkI6l8AD8HEzLq329r4HfCJt3SdY6PQ7pL2v5LskzkYxGKrxUAj84aP7Q9YP7PCo0EJ
         50xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125331; x=1798730131;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VYWb8ucIydJyDXAWgYL0Oilw3qf9ovfcd+jmAZn9zM=;
        b=TPesrAMTmFvwTimuDEZCRTCKoetph69YIQkYNmbCS023FfVIKyrj+LDh8LpB8yTEsD
         Qs9HacAkiF2c3jHTWaPd6lzwXUBz6Y2gpOtRJftmQrE2/75bQGUBuuD9DNKXK8f/wpLi
         aql19CHIkc94jvj00zyOkfmBQuikIXnCBHHHn7PI4RC+k+u77uXuIRKQQHcf+UJ45eD6
         /C34mnXS3jVc6TRhwoeBRXQVbhH3m/7eL389k2fXZNmKvjI9teJyzF+wt6mzNa9vnFDX
         YEWPiswpNUnODU1cPXG8vhyz7T1ThWdCwepi27V0eRSIy6FEndVd98WvToM0abhVMieA
         B4Mw==
X-Forwarded-Encrypted: i=1; AL+hErFIS+n63/bagoWCDO2W1AZ4BEl+cEimBCZqiXBjzydfDGxlLAMrcIHrYseA9DkIdonVnkzO3jW3Fp0XEIXA@vger.kernel.org
X-Gm-Message-State: AB4q+uFoEDnr+Vrw6Qak2myWcyszbUNhGOZJGhtcSjqeJ2XnC/dBVNcV
	wpcBFDzoy6cwgW4X1eOKCGHRy4xyaFzW62B4BOBquq35g0pk1/z1WloTPNqMAc7AgJiWadECg0F
	+Lb+opfXfU8E4TIs7/iZ+msiJgvIvSCA+k+QkyCDVHVKKSxuBYOzc53tD4VRYcfGeKdAq
X-Gm-Gg: AZFdTZd1app/8Np5uxjMlMYtpiQ+ebwsGG21/6seyL43+kK7zoNkD+0WhKWn9GiczuR
	KZjP2FuYogC77eohUBqxxndQCY/J85knI7wtNDh0rfCAXelnW9CPf9qoQ3D1aEOPOQm9nEwpiXq
	7K3Rx7SEW1S/o/aVmjyltvz48eptgCe3fLlOPjpbnIg2PLHe8mSrnIzRC+ysJcs6oGbIJ9ESAj9
	4UP3GTVjUnI6aShHC+ciXDesWQaJHeeUQGxXTkw4FjLWVOG0kBsH4JM9P4GI2PWpD6pXRA/Sa+v
	CXLrPNrG4fGLvEdtMTSZL+ZV06ri3S979hg9ORnc5RzLDn+G+RcIFsKNUqi4Gga0Yq+8YoHtKBm
	futEHx/tWlVFdkKTR7CBkGEn6ezpA4JyRJ9NRFPSMdvNScjBpihx7KhRS6H+ul99fF9CHvjiJf+
	42IMNY5kf55zIfLZjSGn7eOSJ+iA==
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr11974191eec.19.1798125330555;
        Thu, 24 Dec 2026 07:15:30 -0800 (PST)
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr11974144eec.19.1798125329988;
        Thu, 24 Dec 2026 07:15:29 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm49606239c88.13.2026.12.24.07.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:15:29 -0800 (PST)
Date: Thu, 24 Dec 2026 23:15:24 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ay03DJaLf7jjoFGU@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: rIKk7MBI7enOPmZJjGaRZsdqYzpRrX8_
X-Proofpoint-GUID: rIKk7MBI7enOPmZJjGaRZsdqYzpRrX8_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfX0jj9K7joPDZ4
 AJkbQMeASBwQKQsTf2MO/tQBO7VfCExcC9J7w26q6FaS/dmEQcgozyhAOp+5NCdKB89ggMAxprh
 EIguPjvZlcji5Qq4L9t3mUmGTA/nEL4=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2d3713 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=CSsoJzI2LgSZYhioXTUA:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfX6TwIeVqKMpyi
 koEPSZPFyRIFohQFctvYMiIWhSr4PtuiZpozTokz/+4jnFhI4in81yZJcrwSvKUqWEmFhDBWVFg
 fmIwIko3HWfryRAqEc6RpVEjomcpz9+O4VZXMuqtmQGg2S1WzUAUl/n5xkUT4SnlomT3piseIlG
 gkFTKc0M25fC2ckCyH6H7oUhFd0RXySuY/UgxVfnyLENYJQ4HulIwF/4aQ4KTt9Gr9bdXgi8OTQ
 eAFURBbFhHzP6wnlY3YJcJ99BGBDlR59vWjjcpkVd/v9QbVbYmd5j+DrN0og0Bry851ycOaFSNu
 lZE7XkNLA3Z/X7d4oUutjKGSccmvcRCRbFat39Oya/wY/A88Ea6QXbtJnhcYIlLYejJNj6J/73P
 a7FAV2p9flqOIL7k2QLy1eAhCfyMtanYyK/8ZapQzFS73MTDjFXl6MNhd/B5Lrh2enK2vNuW5wz
 G31TSfT9LJDYoomwcVQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240060

On Thu, Dec 24, 2026 at 01:17:15PM +0800, Shawn Guo wrote:
> Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
> AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
> misreports its speeds in the PMA extended abilities registers. It
> doesn't. The PHY in question was described in DT without
> "ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
> phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
> Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
> 1.11 = 0x40fc and 1.21 = 0x0003, i.e. 100M, 1G, 2.5G, 5G and 10G.

0x40fc is a typo, and it should be 0x41fc. That said, 10M is also
supported. I will update in v2.

Shawn
