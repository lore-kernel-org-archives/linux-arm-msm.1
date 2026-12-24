Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101977;
	b=HuQOwnf7Yi3aGSycSSaszDuNi2uCL/RNgB/eP0wr5woBvl08n+xkQw2XIv6mTLwDJvxA
	 uWf4Fus/K30sGHmc3LX2CMzYMN903EbZhcOaQko/i/vNg1vxYvitDT7969fwOA0D+lDN+
	 He3ubuqdf1Z3WCl+KL2ir2DnPUpN2pAGBNZ5vlVbhLcvGCYH4ucUPfOnpYsT885BryADP
	 Pm5Pbw5RWRg8erT7q8o/n0Mb6Qs/aS3lCVMiXSx1u2fCUFr+MZZe7WMBdP6bUuNRRoFl+
	 sRPe3x1mLHXBcAWODtbod6BfB1E834ZOku3NhJ9Q4VwO8Mr+S7OLrmSisvnQ+GWWX4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101977;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=Zl298JPip8m9K6vakKi0eBxvBBMSQQhA6UAAjTIo+gh7cGV06L7jWY+/N3VbkGxcOLct
	 aUfYIcNdZWwjhKUPZOG9wlu9rj7OuPD+tJ5Y6iW+NEoKC9Gg2wXedtYifW/io6/CCgc9Z
	 CymW0ymsbLTzNNE93040Yi6SfiGWkMmPME8MReQnpIBUp1ZaLvfi5ykYA5C4XInm6ABT+
	 Sy3NCBZrWdZ2XSM6UDEzWlIoBWdIcULlhe//XVkt2g/j/JaS9cL0Is13HxC8G+bi/vp8v
	 0LVByhboFAjW7BVvvYbieRoT8nEl2AP8UFoYD2q4gMTce6Y/2p0gci/9Pl25mM/F12A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U94cbUlh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KzSd10cM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD86606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD86606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U94cbUlh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KzSd10cM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798101975;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=U94cbUlh4D868rNKDy4jySCq6a94AqNQ5vx9npa4SDMi+Q+TgPa01irUHRQOrAcq0Q9+7N
	1xXMvbldCRZEb08h8JFghebWx5QuOWMWB7Y4jnrOVHyoarMJovruLGkKAWxBstgGVE3DGV
	v8XEOfUeWfdpK4mYtuKx7DpxaKXSWYs=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-652-UXuyUbhAOBGgg1FBqyi_7Q-1; Thu, 24 Dec 2026 08:46:12 +0000
X-MC-Unique: UXuyUbhAOBGgg1FBqyi_7Q-1
X-Mimecast-MFC-AGG-ID: UXuyUbhAOBGgg1FBqyi_7Q_1798101971
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so20236625e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 00:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798101971; x=1798706771; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
        b=KzSd10cMA5nUKptXUIZ2HDVE1w+Rb4Y0m/P6VR5grBrYy/UAD0QNAr/mbEQjJVHXtE
         mpHYX/6ZmGihh6ViKGbTkG8PNA197OCSuwXdNMIxIf9YXqqIhEO262h574+sS2YYpjep
         HeuXQK9uy5+nvgDwa36YgZarvktTEDTkC515XzZjPr7iK8eWsQEok03OLEPcyNLacsUO
         d1gPf0FPjZguIGC3JsJBIgrgnSzzlh9TShqIaKVrmh3pGCUpb8uOZVpFTx6pEexvy4Ec
         VgPqMplnS5G7LLusx3iep/qu6HN5NtT9w1Wz9bSN7N7/9ciPixzbq49Ypu1fAWNBL4zr
         ekKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101971; x=1798706771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
        b=PrjmZoyedDbaneYSY5Ri8R/zjZDA3nKttuIVwqmyKa60YGCir6eqkNKUY2JWpiV6aP
         +1LUMCQxwbw0X4XJrnoklxxv302HIC7rfxOorvYZXci/OqnKrdFHC/PtgQFZb7m5ZFnR
         tCuEbCbk1ul76rAInu584loDm6UdxHsBv2uJ3PywHf3aPD0TcJ5davskx8ODOu3qUmuQ
         cLQhGBbRR7+9+tY716f80JnpgvCO1QihoeRYR2bTS7SxYE9HIhzlzK2QffZiPZc+UeAI
         4kezr+DkFQfcvWSFGUDX0a5t9CPaoHo41A6Kc+0JKrFsLcZEryASe4kX2KXlEiUDH0OE
         tN+g==
X-Forwarded-Encrypted: i=1; AL+hErFMzEd+mzeS1MLdgee2QPNVKn9MaexcUtV6MsxOwFrB3NZkTqYTd+ZIx3KeQJnJjGod93tSbS3NAB0ecL6X@vger.kernel.org
X-Gm-Message-State: AB4q+uEz6soXdeV73xM692jXHxdwYqYblsGmWyd0z3y6y+u0O7kW5oSP
	Zum9VRhqoRVyGJjUHO1y0eGhWKKGfqJ2Olu/1N5T9dQdu/v+zbTReYbeWM3Z9SWA7OKhNR6CQWE
	F/K0198gXn3LYnWjdJx+kw8v172PMZI2NCJYsqK2QI5YghJH000XVqclM+6mj/12ZYhI=
X-Gm-Gg: AZFdTZf7ctNu3UD86wyXPtKeVwRVYQvoVVpKgkfI011dc0ye6LS1Txu4FEWODgB4JiW
	/atf2ANbjZfAsba6EeUiQxC08azDu6KYqbdYQ9KwjMzGKvhzfF1hdtH/IaovR1lsMOTB7wO8+ET
	QRn00phi4k/L0lHi0WJjGsotnwkJ12zdGPQCGPlxmmljcyLi9iE2ofBIHut/iDIZhKv+m52CgF9
	alTFeTs/tDInt5jkQCxJA+3IoMtBDnZ7FfhPcmYbq0U6QNkt45vVNECV9LR9/nZiYDQReIDZYEN
	ZE9KYRdIRXXHzQ2Xa+1vJEOD4N1sKXQ8grzraWMFsj1p7jHmFlJyb6GB8DU954cZqdia6Wf6ij1
	d2+ZXxVJS7OsKJtaMOXIqrAm6DuQ1GAg5CSNiSRUXyd427NgSbZrgzQ==
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675445e9.20.1798101971349;
        Thu, 24 Dec 2026 00:46:11 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675305e9.20.1798101970907;
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm26556868f8f.42.2026.12.24.00.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Date: Thu, 24 Dec 2026 03:46:05 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	Sumit Semwal <sumits@kernel.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH v4 01/25] virtio: Add vendor-specific device ID
Message-ID: <20261224034535-mutt-send-email-mst@kernel.org>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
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
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>

On Thu, Dec 24, 2026 at 11:27:01AM +0530, Jayant Shekhar wrote:
> Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
> vendor-specific VirtIO devices. This allows vendor-specific functions to
> share one VirtIO device ID and be distinguished using their vendor ID and
> platform description.
> 
> The value is proposed for VirtIO TC allocation and must not be merged
> until the ID is formally allocated. The DCP function driver should match
> the generic device ID together with Qualcomm vendor identification and
> the DT-described transport.
> 
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

Right. This needs to wait a bit more.


> ---
>  include/uapi/linux/virtio_ids.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
> index f9056af0c622..9a8b6a6a03a4 100644
> --- a/include/uapi/linux/virtio_ids.h
> +++ b/include/uapi/linux/virtio_ids.h
> @@ -70,6 +70,7 @@
>  #define VIRTIO_ID_GPIO			41 /* virtio gpio */
>  #define VIRTIO_ID_SPI			45 /* virtio spi */
>  #define VIRTIO_ID_MEDIA			48 /* virtio media */
> +#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
>  
>  /*
>   * Virtio Transitional IDs
> 
> -- 
> 2.43.0
